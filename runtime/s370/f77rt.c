/* f77rt.c -- the Fortran 77 I/O runtime for MVS 3.8j: runtime/libf77.c
 * (the SLOW-32 runtime, see PROVENANCE.md) with the MVS differences
 * applied by runtime/s370/port.py, which is where to look for what
 * changed: units are DD names FTnnF001, floating numbers are edited
 * by the exact conversion in f77dtoa.c instead of printf, input
 * numbers by the compiler's own text-to-HFP, and every entry has the
 * eight-character external name of f77rt.h.  Built with cc370 for
 * libc370.  GENERATED -- edit libf77.c or port.py. */
/* libf77.c -- Fortran 77 formatted I/O runtime for SLOW-32.
 *
 * FORMAT is an interpreted mini-language, not something a compiler can
 * expand inline: the edit descriptors are consumed on demand as the I/O
 * list supplies items, repeat counts and nested groups have run-time
 * state, and when the list outlasts the format the format REVERTS --
 * restarting at the last top-level group rather than at the beginning.
 * So the compiler emits a format string plus a sequence of item calls,
 * and this walks the format between them.
 *
 * Numeric rendering defers to snprintf, which on SLOW-32 is David Gay's
 * dtoa; that is what makes F/E/D/G output match a reference Fortran's
 * digits instead of merely being close.
 *
 * Built for SLOW-32 with clang (see build.sh).  fortran/ is in the
 * tree's ordinary universe, so using the host toolchain to produce
 * guest code is the normal arrangement here.
 */
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <stdlib.h>
#include "f77rt.h"
#include "f77dtoa.h"
#define F77REC_WEAK
#include "f77rec.h"
#include "../../backend/s370_hfp.h"
#include "f77std.h"

/* C89 has neither trunc nor round; libc370 is C89. */
static double fio_trunc(double v) { return v < 0.0 ? ceil(v) : floor(v); }
static double fio_round(double v) { return v < 0.0 ? ceil(v - 0.5) : floor(v + 0.5); }
#define trunc fio_trunc
#define round fio_round

/* Text to HFP, exactly, rounded as the compiler rounds constants:
 * to 24 bits while a REAL item is read (fio_rd_short), so that its
 * conversion to float has nothing left to round. */
static int fio_rd_short;
static double fio_strtod(const char *text) {
    unsigned int hi, lo;
    while (*text == ' ' || *text == '\t') text++;
    if (hfp_from_text_n(text, &hi, &lo, fio_rd_short ? 24 : 56) < 0) return 0.0;
    return f77_hfp_make(hi, lo);
}

/* OPEN FILE=name: on MVS the name is a DD name (eight characters,
 * upper case), and the job supplies the data set behind it.  A
 * mode of C's is passed through; libc370 reads the DCB from the DD. */
static FILE *fio_fopen(const char *name, const char *mode) {
    char dd[16];
    int i;
    int n;
    if (strncmp(name, "dd:", 3) == 0) return fopen(name, mode);   /* a unit's own FTnnF001 */
    strcpy(dd, "dd:");
    n = 3;
    for (i = 0; name[i] && n < 11; i++) {
        int c = (unsigned char)name[i];
        if (c == ' ') continue;
        if (c >= 'a' && c <= 'z') c = c - 'a' + 'A';
        dd[n++] = (char)c;
    }
    dd[n] = 0;
    return fopen(dd, mode);
}
#include <ctype.h>

#define FIO_MAXFMT   1024
#define FIO_MAXLINE  1024
#define FIO_MAXGROUP 16

static const char *fio_fmt;      /* format text, without outer parens */
static int   fio_pos;            /* cursor into fio_fmt */
static int   fio_unit;
static char  fio_line[FIO_MAXLINE];
static int   fio_len;

/* Repeat state for the descriptor currently being consumed. */
static int   fio_rep;            /* repeats left on the active descriptor */
static int   fio_desc;           /* active descriptor letter, 0 = none */
static int   fio_w, fio_d;       /* width and digits of the active one */

/* Group stack: start position and remaining count of each open ( ). */
static int   fio_gstart[FIO_MAXGROUP];
static int   fio_gcount[FIO_MAXGROUP];
static int   fio_gdepth;
static int   fio_scale;    /* the kP scale factor in force */

/* Where the last TOP-LEVEL group began, for format reversion. */
static int   fio_revert;

static int   fio_listed;         /* 1 = list-directed (FMT=*) */
static int   fio_first_item;

/* Input state.  The format walker is shared between WRITE and READ;
 * fio_reading flips the direction of the record-affecting descriptors
 * (literals, X, /, end-of-format reversion). */
static int   fio_reading;        /* 1 = READ in progress */
static char  fio_rec[FIO_MAXLINE];  /* current input record */
static int   fio_rlen;
static int   fio_rpos;
static int   fio_ldone;          /* list-directed: '/' seen, rest untouched */
static int   fio_l_pending;      /* list-directed r*c: repeats left on fio_ltok */
static char  fio_ltok[128];

/* Open units.  0/5/6 are preconnected (stderr/stdin/stdout, matching
 * gfortran) and may not be OPENed; everything else goes through the
 * table.  The name is kept for CLOSE (STATUS='DELETE'). */
#define FIO_MAXUNIT 100                  /* units 0-99, as IBM's Fortran numbers them */
#define FIO_MAXNAME 64
static FILE *fio_ufile[FIO_MAXUNIT];
static char  fio_ufname[FIO_MAXUNIT][FIO_MAXNAME];
/* Logical end of file set by ENDFILE (-1 = the physical end): a READ
 * at or past it sees end of file, a WRITE moves it. */
static long  fio_uend[FIO_MAXUNIT];
static int   fio_uend_init;
static int   fio_udirect[FIO_MAXUNIT];   /* ACCESS='DIRECT' */
static int   fio_uunf[FIO_MAXUNIT];      /* FORM='UNFORMATTED' */
static int   fio_urecl[FIO_MAXUNIT];     /* RECL= in bytes */
static int   fio_ubz[FIO_MAXUNIT];       /* BLANK='ZERO' */
static int   fio_rec_next;               /* REC= of the statement about to begin, or 0 */
static int   fio_ucur[FIO_MAXUNIT];      /* direct access: the record the next transfer reaches */
static int   fio_udefm[FIO_MAXUNIT];     /* DEFINE FILE: its records, 0 = no DEFINE FILE */
static int  *fio_udefv[FIO_MAXUNIT];     /* DEFINE FILE: the associated variable */
static int   fio_uaeof[FIO_MAXUNIT];     /* positioned after the endfile record */
static int   fio_recoverable;            /* ERR=/IOSTAT= present: report, do not exit */
static int   fio_err;                    /* set when a recoverable error happened */
/* Unformatted record buffer: assembled on WRITE, consumed on READ;
 * direct access records pass through it too.  Allocated by the first
 * statement that needs it. */
#define FIO_MAXUREC 65536
static unsigned char *fio_urec;
static void fio_exit(int code);
static void fio_urec_need(void) {
    if (fio_urec) return;
    fio_urec = (unsigned char *)malloc(FIO_MAXUREC);
    if (!fio_urec) {
        f77e_msg("f77: no storage for the record buffer (%d bytes)\n", FIO_MAXUREC);
        fio_exit(2);
    }
}
static int   fio_ulen;
static int   fio_upos;
/* Internal file in progress (NULL = external): the CHARACTER entity's
 * records, each fio_ilen bytes, fio_inrec of them, fio_irec next. */
static char *fio_ibuf;
static int   fio_ilen;
static int   fio_inrec;
static int   fio_irec;
static int   fio_draining;       /* wr_end: no reversion at end of format */
static int   fio_bz;             /* BZ in effect: blanks in a field are zeros */
static int   fio_sp;             /* SP in effect: a plus sign on positive numbers */
static int   fio_e;              /* Ew.dEe exponent digits, 0 = default */
/* List-directed layout follows gfortran: INTEGER in a 12-wide field,
 * character items run together after one separating blank. */
static int   fio_prev_char;
static FILE *fio_in;             /* stream of the READ in progress */
static FILE *fio_out;            /* stream of the WRITE in progress */

/* fort370: an error in a statement with ERR= or IOSTAT= (2 in its
 * flags; 8, the end call's code is looked at) is the statement's:
 * fio_status is 2, the items left are not transferred, and the end call
 * returns it.  0 when there is neither, and the caller's message ends
 * the program.  A READ's flags come with its begin; a WRITE's are
 * announced before it (f77_io_ctl), so that one with neither is
 * compiled as it was. */
static int fio_status;
static int fio_rdflags;
static int fio_busy;             /* a statement is in progress (fio_enter) */
static int fio_wrflags;          /* of the WRITE about to begin */
void f77_io_ctl(int flags) { fio_wrflags = flags; }
static int fio_fmt_lim = -1;
/* what was announced for a begin that did not come to use it is not the
 * next statement's */
static void fio_unannounce(void) {
    fio_fmt_lim = -1;
    fio_rec_next = 0;
}
static int fio_bad(void) {
    if ((fio_rdflags & 10) != 10) return 0;
    fio_unannounce();
    fio_status = 2;
    return 1;
}
static void fio_wr_enter(void) {
    fio_status = 0;
    fio_rdflags = fio_wrflags;
    fio_wrflags = 0;
}
static int fio_stmt_end(void) {
    int r = fio_status;
    fio_status = 0;
    fio_rdflags = 0;
    fio_busy = 0;
    return r;
}

/* A READ's begin that does not go on to its list returns r.  With
 * END= or ERR= the program goes there, and no end call follows; with
 * IOSTAT= alone the list and the end call do, so r is kept for them. */
static int fio_begun(int r) {
    if (!r) return 0;
    fio_unannounce();
    fio_status = r;
    fio_rdflags = 0;
    fio_busy = 0;
    return r;
}

static int fio_u0tried;                  /* unit 0's FT00F001 looked for */
void f77e_finish(void) __asm__("F77EFIN");
static void fio_exit(int code) {
    int u;
    f77e_finish();
    if (f77r_closeall) f77r_closeall();
    for (u = 0; u < FIO_MAXUNIT; u++) if (fio_ufile[u]) { fclose(fio_ufile[u]); fio_ufile[u] = 0; }
    f77_flush_std();
    exit(code);
}

/* The unit's DD name, "dd:NAME": the one OPEN named, else FTnnF001. */
static char fio_ddbuf[16];
static const char *fio_ddof(int unit) {
    if (unit > 0 && unit < FIO_MAXUNIT && fio_ufname[unit][0]) return fio_ufname[unit];
    sprintf(fio_ddbuf, "dd:FT%02dF001", unit);
    return fio_ddbuf;
}

static FILE *fio_resolve(int unit, int writing) {
    if (unit >= 0 && unit < FIO_MAXUNIT && fio_ufile[unit]) return fio_ufile[unit];
    if (unit == 0 && writing) {
        /* unit 0 is the DD FT00F001 when the job has one, as VS
         * FORTRAN has it, and SYSTERM otherwise */
        if (!fio_u0tried) { fio_u0tried = 1; fio_ufile[0] = fopen("dd:FT00F001", "w"); }
        return fio_ufile[0] ? fio_ufile[0] : stderr;
    }
    if (unit == 0) return stdin;
    if (unit > 0 && unit < FIO_MAXUNIT && fio_udirect[unit])
        return F77_NOFILE; /* a placeholder: f77rec.c transfers direct-access records, never through it */
    if (unit > 0 && unit < FIO_MAXUNIT && fio_ufname[unit][0]) {
        /* a unit OPENed by name, or closed by REWIND: its data set,
         * opened now in the direction this statement takes */
        FILE *f;
        char *mode;
        if (fio_udirect[unit]) mode = writing ? "rb+" : "rb";
        else if (fio_uunf[unit]) mode = writing ? "wb" : "rb";
        else mode = writing ? "w" : "r";
        f = fopen(fio_ufname[unit], mode);
        if (!f && fio_udirect[unit] && writing) f = fopen(fio_ufname[unit], "wb+");
        if (!f && fio_udirect[unit] && writing) f = fopen(fio_ufname[unit], "wb");
        if (f) { fio_ufile[unit] = f; return f; }
        if (fio_bad()) return 0;
        f77e_msg("f77: unit %d (%s) cannot be opened for %s\n", unit, fio_ufname[unit], writing ? "WRITE" : "READ");
        fio_exit(2);
    }
    if (unit > 0 && unit < FIO_MAXUNIT) {
        /* Preconnected unit: the DD name FTnnF001, as IBM's Fortran
         * names them, opened on first use for the direction asked. */
        char nm[FIO_MAXNAME];
        FILE *f;
        sprintf(nm, "dd:FT%02dF001", unit);
        f = fio_fopen(nm, writing ? "w" : "r");
        if (f) {
            fio_ufile[unit] = f;
            strcpy(fio_ufname[unit], nm);
            fio_uend[unit] = -1;
            fio_udirect[unit] = 0; fio_uunf[unit] = 0; fio_urecl[unit] = 0; fio_ubz[unit] = 0;
            return f;
        }
    }
    /* no such DD: the job's SYSPRINT or SYSIN stand in for 6 and 5 */
    if (writing && unit == 6) return stdout;
    if (!writing && unit == 5) return stdin;
    if (fio_bad()) return 0;
    f77e_msg("f77: unit %d (DD FT%02dF001) is not open for %s\n",
            unit, unit, writing ? "WRITE" : "READ");
    fio_exit(2);
    return 0;
}

/* Case-insensitive match of a counted, possibly blank-padded Fortran
 * string against a keyword. */
static int fio_str_is(const char *s, int len, const char *kw) {
    int i;
    for (i = 0; i < len && kw[i]; i++) {
        int c = s[i];
        if (c >= 'a' && c <= 'z') c = c - 'a' + 'A';
        if (c != kw[i]) return 0;
    }
    if (kw[i]) return 0;
    for (; i < len; i++) if (s[i] != ' ') return 0;
    return 1;
}

/* The output line has a cursor (fio_col) distinct from its length:
 * X and T editing move the cursor, characters are written at it
 * (overwriting, or extending the line with blanks when the cursor is
 * past the end), so `T1` after text overprints and trailing X emits no
 * blanks -- both as gfortran does. */
static int fio_col;
static void fio_putc(int c) {
    if (fio_col >= FIO_MAXLINE - 1) return;
    while (fio_len < fio_col) fio_line[fio_len++] = ' ';
    fio_line[fio_col] = (char)c;
    fio_col++;
    if (fio_col > fio_len) fio_len = fio_col;
}

static void fio_puts(const char *s) {
    while (*s) fio_putc(*s++);
}

static int fio_unit;             /* unit of the statement in progress */

/* An error FORTRAN H's library reports and recovers from (IHCnnnI);
 * the statement goes on, or is skipped, as H's does. */
static void fio_ihc(int n, const char *text) {
    f77e_sayio(n, text);
}

/* Character k of the input record; past its end, a blank.  A field
 * that runs past the end of a DEFINE FILE's record is FORTRAN H's
 * IHC212I, with the record, once a record. */
static int fio_rover;            /* this record's end has been run past */
static int fio_rch(int k) {
    static char t[FIO_MAXLINE + 64];
    if (k < fio_rlen) return fio_rec[k];
    if (!fio_rover && !fio_ibuf && fio_unit > 0 && fio_unit < FIO_MAXUNIT && fio_udefm[fio_unit]) {
        int n;
        sprintf(t, "IBCOM - FORMATTED I/O, END OF RECORD ON UNIT %4d\n0", fio_unit);
        n = (int)strlen(t);
        memcpy(t + n, fio_rec, (size_t)fio_rlen);
        t[n + fio_rlen] = 0;
        fio_ihc(212, t);
    }
    fio_rover = 1;
    return ' ';
}

static void fio_flush_line(void) {
    FILE *f;
    fio_line[fio_len] = 0;
    fio_col = 0;
    if (fio_ibuf) {
        int i;
        if (fio_irec >= fio_inrec) {
            if (fio_bad()) { fio_len = 0; return; }
            f77e_msg("f77: WRITE past the end of an internal file\n");
            fio_exit(2);
        }
        if (fio_len > fio_ilen) {
            if (fio_bad()) { fio_len = 0; return; }
            f77e_msg("f77: record longer than the internal file (%d > %d)\n", fio_len, fio_ilen);
            fio_exit(2);
        }
        memcpy(fio_ibuf + fio_irec * fio_ilen, fio_line, (size_t)fio_len);
        for (i = fio_len; i < fio_ilen; i++) fio_ibuf[fio_irec * fio_ilen + i] = ' ';
        fio_irec++;
        fio_len = 0;
        return;
    }
    if (fio_unit > 0 && fio_unit < FIO_MAXUNIT && fio_udirect[fio_unit]) {
        int recl = fio_urecl[fio_unit];
        int i;
        if (fio_len > recl && fio_udefm[fio_unit]) {
            /* FORTRAN H's: the record is cut, with two messages */
            char t[80];
            sprintf(t, "IBCOM - FORMATTED I/O, END OF RECORD ON UNIT %4d", fio_unit);
            fio_ihc(212, t);
            sprintf(t, "FIOCS - SEQUENTIAL I/O STATEMENTS USED FOR DIRECT ACCESS DATA SET %6d", fio_unit);
            fio_ihc(231, t);
            fio_len = recl;
        }
        if (fio_len > recl) {
            if (fio_bad()) { fio_len = 0; return; }
            f77e_msg("f77: record longer than RECL (%d > %d)\n", fio_len, recl);
            fio_exit(2);
        }
        fio_urec_need();
        memcpy(fio_urec, fio_line, (size_t)fio_len);
        for (i = fio_len; i < recl; i++) fio_urec[i] = ' ';
        if (f77d_write(fio_unit, fio_ddof(fio_unit), recl, fio_ucur[fio_unit], fio_urec, ' ') != 0) {
            if (fio_bad()) { fio_len = 0; return; }
            f77e_msg("f77: unit %d: record %d was not written\n", fio_unit, fio_ucur[fio_unit]);
            fio_exit(2);
        }
        fio_ucur[fio_unit]++;
        fio_len = 0;
        return;
    }
    /* All fio_len bytes: a CHARACTER item may hold X'00', which
     * fputs took for the end of the record and dropped the rest. */
    f = fio_out ? fio_out : stdout;
    if (fio_len == 0) fputc(' ', f);
    fwrite(fio_line, 1, (size_t)fio_len, f);
    fputc('\n', f);
    fio_len = 0;
    if (fio_unit > 0 && fio_unit < FIO_MAXUNIT && fio_unit != 5 && fio_unit != 6)
        fio_uend[fio_unit] = ftell(f);
}

/* SP: a positive number gets a leading plus. */
static void fio_plus(char *buf) {
    if (!fio_sp) return;
    if (buf[0] == '-' || buf[0] == '+' || buf[0] == 0) return;
    memmove(buf + 1, buf, strlen(buf) + 1);
    buf[0] = '+';
}

/* A numeric field one column too wide whose first character is the
 * optional zero before the decimal point drops that zero (F77
 * 13.5.9.2: the zero is optional, and gfortran omits it exactly then). */
static void fio_drop_zero(char *buf, int w) {
    int n = (int)strlen(buf);
    if (w <= 0 || n != w + 1) return;
    if (buf[0] == '0' && buf[1] == '.') memmove(buf, buf + 1, (size_t)n);
    else if ((buf[0] == '-' || buf[0] == '+') && buf[1] == '0' && buf[2] == '.') memmove(buf + 1, buf + 2, (size_t)(n - 1));
}

static void fio_pad(int n) { if (n > 0) fio_col += n; }
/* Blanks that are part of a field (G editing's trailer) are written. */
static void fio_blanks(int n) { while (n-- > 0) fio_putc(' '); }

/* Right-justify `s` in a field of `w`; a field too narrow is filled
 * with asterisks, which is what Fortran does rather than overflowing. */
static void fio_field(const char *s, int w) {
    int n = (int)strlen(s);
    if (w <= 0) { fio_puts(s); return; }
    if (n > w) { while (w-- > 0) fio_putc('*'); return; }
    fio_pad(w - n);
    fio_puts(s);
}

static int fio_isdigit(int c) { return c >= '0' && c <= '9'; }

/* Fetch the next input record.  Returns 1 at end of file.  A record
 * shorter than the fields read from it behaves as if blank-padded,
 * which fio_field_in provides by supplying blanks past fio_rlen. */
static int fio_getrec(void) {
    fio_rover = 0;
    if (fio_ibuf) {
        if (fio_irec >= fio_inrec) return 1;
        memcpy(fio_rec, fio_ibuf + fio_irec * fio_ilen, (size_t)fio_ilen);
        fio_rlen = fio_ilen;
        fio_rpos = 0;
        fio_irec++;
        return 0;
    }
    if (fio_unit > 0 && fio_unit < FIO_MAXUNIT && fio_uend[fio_unit] >= 0 &&
        fio_in && ftell(fio_in) >= fio_uend[fio_unit]) { fio_uaeof[fio_unit] = 1; return 1; }
    if (fio_unit > 0 && fio_unit < FIO_MAXUNIT && fio_udirect[fio_unit]) {
        int recl = fio_urecl[fio_unit];
        size_t n;
        if (recl > FIO_MAXLINE - 1) recl = FIO_MAXLINE - 1;
        fio_urec_need();
        if (f77d_read(fio_unit, fio_ddof(fio_unit), fio_urecl[fio_unit], fio_ucur[fio_unit], fio_urec) != 0) {
            if (fio_bad()) return 1;
            f77e_msg("f77: unit %d: record %d does not exist\n", fio_unit, fio_ucur[fio_unit]);
            fio_exit(2);
        }
        fio_ucur[fio_unit]++;
        memcpy(fio_rec, fio_urec, (size_t)recl);
        n = (size_t)recl;
        fio_rlen = (int)n;
        fio_rpos = 0;
        return 0;
    }
    /* fgets, counted: a record may hold CHAR(0), where strlen stopped. */
    {
        FILE *in = fio_in ? fio_in : stdin;
        int c = 0, n = 0;
        while (n < FIO_MAXLINE - 1 && (c = getc(in)) != EOF) {
            fio_rec[n++] = (char)c;
            if (c == '\n') break;
        }
        if (n == 0) {
            if (fio_unit > 0 && fio_unit < FIO_MAXUNIT) fio_uaeof[fio_unit] = 1;
            return 1;
        }
        fio_rec[n] = '\0';
        fio_rlen = n;
    }
    while (fio_rlen > 0 &&
           (fio_rec[fio_rlen - 1] == '\n' || fio_rec[fio_rlen - 1] == '\r'))
        fio_rlen--;
    fio_rpos = 0;
    return 0;
}

/* fort370: how the READ in progress stands: 0, 1 at an end of file the
 * statement handles, 2 at an error it handles.  Once it is not 0 the
 * items left are not transferred, and the end call returns it, for the
 * compiled code to go to END= and set IOSTAT= by, as it does after the
 * begin.
 *
 * The flags of a READ's begin: 1, it handles an end of file (END= or
 * IOSTAT=); 2, an error (ERR= or IOSTAT=); 8, it was compiled to look
 * at the end call's code.  Code without the 8 is older: its 2 may be an
 * IOSTAT=, and it can be told of an end of file only by the begin. */
#define FIO_EOF_OK(f)  (((f) & 8) ? ((f) & 1) : ((f) & 3))
#define FIO_EOF_MID(f) (((f) & 9) == 9)

/* End of file with nowhere to go.  An internal file, which FORTRAN H
 * has not, says so in the runtime's words. */
static void fio_ateof(void) {
    if (fio_unit >= 0) { f77e_eof(fio_unit); fio_exit(16); }
    f77e_msg("f77: end of file on READ\n");
}

/* The next record of a READ already begun.  Returns 1 at an end of file
 * the statement handles; without END= or IOSTAT= it is fatal. */
static int fio_next_record(void) {
    if (fio_status) return 1;
    if (fio_getrec()) {
        if (fio_status) return 1;
        if (FIO_EOF_MID(fio_rdflags)) { fio_status = 1; return 1; }
        fio_ateof();
        fio_exit(2);
    }
    return 0;
}

static int fio_number(void) {
    int v = 0;
    while (fio_isdigit(fio_fmt[fio_pos]))
        v = v * 10 + (fio_fmt[fio_pos++] - '0');
    return v;
}

/* fort370: a format given at run time -- a CHARACTER variable, an
 * array, an expression -- is checked before it is used, as the compiler
 * checks the ones it can see (fort370 issues 24, 25).  Blanks are not
 * significant in a format outside its quoted strings and nH text (F77
 * 13.1.2, 3.1.6): VS FORTRAN takes ( 3I 2), and a format built with
 * WRITE (FMT, '(''('',I2,''I'',I2,'')'')') has them.  fio_fmt_prep
 * copies the format to fio_fbuf without them, up to its closing ),
 * a "string" made an 'string'; fio_fmt_check then refuses what is
 * certainly wrong.  A malformed format used to be read some other way:
 * (HI,MOM) skipped the M, O and M and reverted with no data descriptor,
 * one empty record per pass, 150,000 records. */
static char fio_fbuf[FIO_MAXFMT];
static const char *fio_fmt_why;          /* why the format was refused */
static int   fio_since_data;             /* a data descriptor since the last reversion */
static int   fio_ftext;                  /* fio_fbuf's end of the last nH or quoted text */

/* Digits here are a width, not a count: the last character copied
 * takes one (Iw, Tc, TLc, Fw.d, Ew.dEe), and BZ's Z does not. */
static int fio_fmt_width_next(int j) {
    int c, b;
    if (j == 0 || j == fio_ftext) return 0;
    c = toupper((unsigned char)fio_fbuf[j - 1]);
    b = j >= 2 ? toupper((unsigned char)fio_fbuf[j - 2]) : 0;
    if (c == 'Z') return b != 'B';
    return c == 'I' || c == 'F' || c == 'E' || c == 'D' || c == 'G' ||
           c == 'L' || c == 'A' || c == 'O' || c == 'T' || c == 'R' || c == '.';
}

static int fio_fmt_prep(const char *fmt) {
    int i, j, depth, q, n;
    i = 0;
    j = 0;
    depth = 0;
    fio_ftext = -1;
    while (fmt[i] == ' ') i++;
    if (fmt[i] != '(') { fio_fmt_why = "a format begins with ("; return -1; }
    for (;;) {
        int c = fmt[i];
        if (j >= FIO_MAXFMT - 2) { fio_fmt_why = "the format is too long, or ends without its )"; return -1; }
        if (c == 0) { fio_fmt_why = "the format ends without its )"; return -1; }
        if (c == ' ') { i++; continue; }
        if (c == '\'' || c == '"') {
            q = c;
            fio_fbuf[j++] = '\'';
            i++;
            for (;;) {
                if (fmt[i] == 0 || j >= FIO_MAXFMT - 3) { fio_fmt_why = "a quoted string runs past the end of the format"; return -1; }
                if (fmt[i] == q) {
                    if (fmt[i + 1] != q) { i++; break; }
                    i++;                             /* '' or "" stands for one */
                }
                if (fmt[i] == '\'') fio_fbuf[j++] = '\'';
                fio_fbuf[j++] = fmt[i++];
            }
            fio_fbuf[j++] = '\'';
            fio_ftext = j;
            continue;
        }
        if (fio_isdigit(c) && !fio_fmt_width_next(j)) {
            /* a count: nH takes the n characters after it as they are */
            n = 0;
            while (fio_isdigit(fmt[i]) || fmt[i] == ' ') {
                if (fmt[i] != ' ') {
                    if (j >= FIO_MAXFMT - 2) { fio_fmt_why = "the format is too long"; return -1; }
                    n = n * 10 + (fmt[i] - '0');
                    fio_fbuf[j++] = fmt[i];
                }
                i++;
            }
            if (fmt[i] == 'H' || fmt[i] == 'h') {
                if (n == 0) { fio_fmt_why = "0H is no Hollerith string"; return -1; }
                if (j + n >= FIO_MAXFMT - 2) { fio_fmt_why = "the format is too long"; return -1; }
                fio_fbuf[j++] = fmt[i++];
                while (n-- > 0) {
                    if (fmt[i] == 0) { fio_fmt_why = "nH wants more characters than the format has"; return -1; }
                    fio_fbuf[j++] = fmt[i++];
                }
                fio_ftext = j;
            }
            continue;
        }
        fio_fbuf[j++] = (char)c;
        i++;
        if (c == '(') depth++;
        if (c == ')' && --depth == 0) break;  /* what follows is ignored (F77 13.1.1) */
    }
    fio_fbuf[j] = 0;
    return 0;
}

static int fio_fmt_digits(const char *s, int *i) {
    int v = 0;
    if (!fio_isdigit(s[*i])) return -1;
    while (fio_isdigit(s[*i])) { v = v * 10 + (s[*i] - '0'); *i = *i + 1; }
    return v;
}

/* The compiler's f77_check_format, on fio_fbuf: no blanks, an nH's
 * count known good, one ) at the end. */
static int fio_fmt_check(void) {
    const char *s = fio_fbuf;
    static char why[64];
    int i = 1, c, cnt;
    for (;;) {
        c = s[i];
        if (c == 0) return 0;
        if (c == ',' || c == '/' || c == ':' || c == '(' || c == ')') { i++; continue; }
        if (c == '\'') {
            i++;
            for (;;) {
                if (s[i] == '\'') { if (s[i + 1] == '\'') { i += 2; continue; } i++; break; }
                i++;
            }
            continue;
        }
        cnt = -1;
        if (c == '+' || c == '-') {
            i++;
            cnt = fio_fmt_digits(s, &i);
            if (cnt < 0 || toupper((unsigned char)s[i]) != 'P') { fio_fmt_why = "a sign belongs to a scale factor, nP"; return -1; }
        } else if (fio_isdigit(c)) {
            cnt = fio_fmt_digits(s, &i);
        }
        c = toupper((unsigned char)s[i]);
        if (c == 'H') {
            if (cnt < 0) { fio_fmt_why = "H needs its count, nH"; return -1; }
            i = i + 1 + cnt;                 /* fio_fmt_prep counted it */
            continue;
        }
        if (cnt >= 0 && c == '(') { i++; continue; }
        if (c == 'X' || (cnt >= 0 && c == 'P')) { i++; continue; }
        if (c == 'T') {
            i++;
            c = toupper((unsigned char)s[i]);
            if (c == 'L' || c == 'R') i++;
            if (fio_fmt_digits(s, &i) < 0) { fio_fmt_why = "T, TL and TR take a column"; return -1; }
            continue;
        }
        if (c == 'S') {
            i++;
            c = toupper((unsigned char)s[i]);
            if (c == 'P' || c == 'S') i++;
            continue;
        }
        if (c == 'B') {
            i++;
            c = toupper((unsigned char)s[i]);
            if (c == 'N' || c == 'Z') { i++; continue; }
            fio_fmt_why = "B is BN or BZ";
            return -1;
        }
        if (c == 'A' || c == 'Z' || c == 'O') {
            i++;
            (void)fio_fmt_digits(s, &i);
            continue;
        }
        if (c == 'I' || c == 'F' || c == 'E' || c == 'D' || c == 'G' || c == 'L') {
            i++;
            if (fio_fmt_digits(s, &i) < 0) {
                sprintf(why, "%c needs a width", c);
                fio_fmt_why = why;
                return -1;
            }
            if (s[i] == '.') {
                i++;
                if (fio_fmt_digits(s, &i) < 0) { fio_fmt_why = "a . needs digits after it"; return -1; }
            }
            if ((c == 'E' || c == 'G' || c == 'D') && toupper((unsigned char)s[i]) == 'E') {
                i++;
                if (fio_fmt_digits(s, &i) < 0) { fio_fmt_why = "Ee needs its digits"; return -1; }
            }
            continue;
        }
        if (cnt >= 0) {
            fio_fmt_why = c == ')' || c == ',' || c == '/' || c == ':' ? "a count with no descriptor after it"
                                                : "a count before something that is no edit descriptor";
            return -1;
        }
        sprintf(why, "%c is no edit descriptor", s[i]);
        fio_fmt_why = why;
        return -1;
    }
}

/* The format as it was given, for the message: up to its ) or 80
 * characters. */
static void fio_fmt_fail(const char *fmt) {
    int n = 0, depth = 0;
    while (fmt[n] && n < 80) {
        if (fmt[n] == '(') depth++;
        if (fmt[n] == ')' && --depth == 0) { n++; break; }
        n++;
    }
    f77e_msg("f77: FORMAT: %s\n  in: %.*s\n", fio_fmt_why, n, fmt);
}

/* A CHARACTER format is its declared length, not up to a 0 byte (F77
 * 13.1.1): f77_fmt_lim, called just before the begin, gives that
 * length, and the format is read from a copy that ends there.  -1 for
 * a FORMAT statement or an ASSIGNed label, whose text ends in a 0. */
static char fio_flim[FIO_MAXFMT + 1];
void f77_fmt_lim(int n) { fio_fmt_lim = n; }

/* 0, fio_fmt the checked format; -1 refused, the message written. */
static int fio_fmt_use(const char *fmt) {
    int lim = fio_fmt_lim;
    fio_fmt_lim = -1;
    if (fmt && lim >= 0) {
        int n = lim < FIO_MAXFMT ? lim : FIO_MAXFMT;
        memcpy(fio_flim, fmt, (size_t)n);
        fio_flim[n] = 0;
        fmt = fio_flim;
    }
    if (fmt != fio_fbuf) {
        if (fio_fmt_prep(fmt) < 0 || fio_fmt_check() < 0) {
            if (!fio_bad()) fio_fmt_fail(fmt);
            return -1;
        }
    }
    fio_fmt = fio_fbuf;
    return 0;
}

/* Items remain and the format is at its end: it is used again from
 * the reversion point (F77 13.3) -- unless it has had no data
 * descriptor since it last was, when it would make empty records for
 * ever.  F77 forbids it; VS FORTRAN stops the program too. */
static int fio_no_data(void) {
    if (!fio_since_data) {
        if (fio_bad()) return 1;
        fio_flush_line();
        f77e_msg("f77: FORMAT: no data edit descriptor for the items left\n");
        fio_exit(2);
    }
    fio_since_data = 0;
    return 0;
}

/* Walk the format, emitting literal items, until a DATA descriptor is
 * reached.  Returns its letter, or 0 if the format ran out with no data
 * descriptor left (which ends the record). */
static int fio_next_desc(void) {
    int c;
    int n;
    int item_start;
    int nneg;
    int guard = 0;

    for (;;) {
        if (++guard > 100000) return 0;          /* malformed format */
        c = fio_fmt[fio_pos];

        if (c == 0) {
            /* End of format.  If items remain, revert to the last
             * top-level group; otherwise the record is done.  On input,
             * a new record is taken where output would start a new
             * line. */
            if (fio_gdepth > 0) { fio_gdepth = 0; }
            if (fio_draining || fio_revert < 0) return 0;
            if (fio_no_data()) return 0;
            fio_pos = fio_revert;
            if (fio_fmt[fio_pos] == 0) return 0;
            if (fio_reading) { if (fio_next_record()) return 0; }
            else { fio_flush_line(); if (fio_status) return 0; }
            continue;
        }
        if (c == ' ' || c == ',') { fio_pos++; continue; }

        if (c == 'S' || c == 's') {
            /* S, SP, SS: optional plus sign control, sticky (13.5.6) */
            fio_pos++;
            if (fio_fmt[fio_pos] == 'P' || fio_fmt[fio_pos] == 'p') { fio_sp = 1; fio_pos++; }
            else if (fio_fmt[fio_pos] == 'S' || fio_fmt[fio_pos] == 's') { fio_sp = 0; fio_pos++; }
            else fio_sp = 0;
            continue;
        }
        if (c == ':') {
            /* colon editing: ends format control when no items remain */
            fio_pos++;
            if (fio_draining) return 0;
            continue;
        }
        if ((c == 'B' || c == 'b') &&
            (fio_fmt[fio_pos + 1] == 'N' || fio_fmt[fio_pos + 1] == 'n' ||
             fio_fmt[fio_pos + 1] == 'Z' || fio_fmt[fio_pos + 1] == 'z')) {
            /* BN / BZ: blank interpretation on input, sticky for the
             * rest of the statement (13.5.8). */
            fio_bz = (fio_fmt[fio_pos + 1] == 'Z' || fio_fmt[fio_pos + 1] == 'z');
            fio_pos += 2;
            continue;
        }

        if (c == '/') {
            fio_pos++;
            if (fio_reading) { if (fio_next_record()) return 0; }
            else { fio_flush_line(); if (fio_status) return 0; }
            continue;
        }

        if (c == '\'') {
            /* Apostrophe editing is output-only in F77; on input the
             * text is skipped rather than transferred. */
            fio_pos++;
            while (fio_fmt[fio_pos]) {
                if (fio_fmt[fio_pos] == '\'') {
                    if (fio_fmt[fio_pos + 1] == '\'') {
                        if (!fio_reading) fio_putc('\'');
                        fio_pos += 2;
                        continue;
                    }
                    fio_pos++;
                    break;
                }
                if (!fio_reading) fio_putc(fio_fmt[fio_pos]);
                fio_pos++;
            }
            continue;
        }

        if (c == ')') {
            if (fio_gdepth == 0) {
                /* The outer close: the end of the format.  A format in
                 * a CHARACTER entity has no terminator after it, so
                 * this, not the NUL, is what ends it. */
                if (fio_draining || fio_revert < 0) return 0;
                if (fio_no_data()) return 0;
                fio_pos = fio_revert;
                if (fio_fmt[fio_pos] == 0) return 0;
                if (fio_reading) { if (fio_next_record()) return 0; }
                else { fio_flush_line(); if (fio_status) return 0; }
                continue;
            }
            fio_pos++;
            fio_gdepth--;
            if (--fio_gcount[fio_gdepth] > 0) {
                fio_pos = fio_gstart[fio_gdepth];
                fio_gdepth++;
            }
            continue;
        }

        item_start = fio_pos;
        nneg = 0;
        if (c == '-' && fio_isdigit(fio_fmt[fio_pos + 1])) { fio_pos++; nneg = 1; c = fio_fmt[fio_pos]; }
        n = fio_isdigit(c) ? fio_number() : 1;
        c = fio_fmt[fio_pos];

        if (c == '(') {
            fio_pos++;
            if (fio_gdepth < FIO_MAXGROUP) {
                fio_gstart[fio_gdepth] = fio_pos;
                fio_gcount[fio_gdepth] = n;
                fio_gdepth++;
                /* Reversion restarts at the last TOP-LEVEL group
                 * INCLUDING its repeat count, so remember where the
                 * count began -- not where the paren is.  Pointing at
                 * the paren silently drops the count, so `2(I2,'-')'
                 * printed one pair per record after reversion instead
                 * of two. */
                if (fio_gdepth == 1) fio_revert = item_start;
            }
            continue;
        }
        if (c == 'X' || c == 'x') {
            fio_pos++;
            if (fio_reading) fio_rpos += n;   /* skip columns */
            else fio_pad(n);
            continue;
        }
        if (c == 'T' || c == 't') {
            /* Tn: to column n; TLn / TRn: n columns left / right */
            int dir = 0;
            fio_pos++;
            if (fio_fmt[fio_pos] == 'L' || fio_fmt[fio_pos] == 'l') { dir = -1; fio_pos++; }
            else if (fio_fmt[fio_pos] == 'R' || fio_fmt[fio_pos] == 'r') { dir = 1; fio_pos++; }
            n = fio_isdigit(fio_fmt[fio_pos]) ? fio_number() : 1;
            if (fio_reading) {
                if (dir == 0) fio_rpos = n - 1;
                else fio_rpos += dir * n;
                if (fio_rpos < 0) fio_rpos = 0;
            } else {
                if (dir == 0) fio_col = n - 1;
                else fio_col += dir * n;
                if (fio_col < 0) fio_col = 0;
            }
            continue;
        }
        if (c == 'H' || c == 'h') {
            fio_pos++;
            while (n-- > 0 && fio_fmt[fio_pos]) {
                if (!fio_reading) fio_putc(fio_fmt[fio_pos]);
                fio_pos++;
            }
            continue;
        }
        if (c == 'P' || c == 'p') { fio_pos++; fio_scale = nneg ? -n : n; continue; }   /* kP: sticky until the next P (13.5.9) */

        /* Data descriptors */
        if (c=='I'||c=='i'||c=='F'||c=='f'||c=='E'||c=='e'||
            c=='D'||c=='d'||c=='G'||c=='g'||c=='A'||c=='a'||
            c=='L'||c=='l'||c=='Z'||c=='z') {
            fio_pos++;
            fio_w = fio_isdigit(fio_fmt[fio_pos]) ? fio_number() : 0;
            fio_d = 0;
            if (fio_fmt[fio_pos] == '.') { fio_pos++; fio_d = fio_number(); }
            /* Ew.dEe -- e digits in the exponent */
            fio_e = 0;
            if (fio_fmt[fio_pos] == 'E' || fio_fmt[fio_pos] == 'e') {
                int save = fio_pos;
                fio_pos++;
                if (fio_isdigit(fio_fmt[fio_pos])) fio_e = fio_number();
                else fio_pos = save;
            }
            fio_rep = n;
            fio_desc = toupper((unsigned char)c);
            fio_since_data = 1;
            return fio_desc;
        }

        fio_pos++;   /* unknown descriptor: skip it rather than hang */
    }
}

/* Obtain the descriptor for the next item, honouring repeat counts. */
static int fio_want(void) {
    if (fio_desc && fio_rep > 0) return fio_desc;
    fio_desc = 0;
    return fio_next_desc();
}

static void fio_consumed(void) {
    if (fio_rep > 0) fio_rep--;
    if (fio_rep == 0) fio_desc = 0;
}

/* Fortran's E output is NOT C's.  C's %E gives `d.dddddd E-07`; the
 * Fortran E descriptor normalises the mantissa to less than one, giving
 * `0.dddddddE-06` -- same value, mantissa shifted one place right and
 * the exponent incremented.  Getting this wrong is invisible on small
 * examples and wrong on every real numeric report, so it is done by
 * rewriting C's output rather than by trying to coax printf into it.
 *
 * `letter` is the exponent letter to emit (E or D).
 */
static void fio_efmt(char *out, int outsz, double v, int nd, int letter) {
    char tmp[64];
    char cf[16];
    char *p;
    char *q;
    int expv;
    int neg;
    int i;
    int n;
    int k;
    int nsig;

    if (nd <= 0) nd = 6;
    k = fio_scale;
    if (k <= -nd || k >= nd + 2) k = 0;             /* out of 13.5.9's range: no effect */
    nsig = k > 0 ? nd + 1 : nd + k;                 /* significant digits shown */
    if (nsig < 1) nsig = 1;
    /* the exact digits, rounded half up: value = 0.digits * 10^expv */
    expv = f77_fmt_e(v, nsig, tmp + 40, &neg);
    n = nsig;
    (void)cf; (void)p; (void)i;
    if (v == 0.0) { expv = 0; neg = 0; }

    q = out;
    if (neg) *q++ = '-';
    if (k > 0) {                                    /* k digits ahead of the point */
        for (i = 0; i < k && i < n; i++) *q++ = tmp[40 + i];
        *q++ = '.';
        for (; i < n && (q - out) < outsz - 8; i++) *q++ = tmp[40 + i];
    } else {
        *q++ = '0';
        *q++ = '.';
        for (i = k; i < 0 && (q - out) < outsz - 8; i++) *q++ = '0';   /* |k| leading zeros */
        for (i = 0; i < n && (q - out) < outsz - 8; i++) *q++ = tmp[40 + i];
    }
    if (v != 0.0) expv = expv - k;    /* zero's exponent is 0 whatever k: 1PE10.2 is 0.00E+00 */
    {
        /* Exponent: Ew.dEe gives e digits after the letter and sign;
         * without e, two digits with the letter up to |exp| 99, three
         * digits and no letter up to 999 (13.5.9.2.2).  An exponent
         * that needs more digits than its field is written in full,
         * which makes the item too wide and the field asterisks. */
        int sign = expv < 0 ? '-' : '+';
        int digits;
        char dbuf[16];
        int nd = 0;
        int i2;
        if (expv < 0) expv = -expv;
        digits = fio_e > 0 ? fio_e : (expv <= 99 ? 2 : 3);
        if (fio_e == 0 && expv > 99 && expv <= 999) { /* no letter */ }
        else *q++ = (char)letter;
        *q++ = (char)sign;
        do { dbuf[nd++] = (char)('0' + expv % 10); expv /= 10; } while (expv > 0 && nd < 15);
        while (nd < digits && nd < 15) dbuf[nd++] = '0';
        for (i2 = nd - 1; i2 >= 0; i2--) *q++ = dbuf[i2];
    }
    *q = 0;
}

/* List-directed REAL output, gfortran's layout: one separating blank,
 * then for REAL(4) a 16-column field (DOUBLE: 25) holding either an F
 * form with 9 (17) significant digits right-justified in the first 12
 * (20) columns followed by 4 (5) blanks, when 0.1 <= |v| < 10^9
 * (10^17) or v is zero, or an ES form d.ddddddddE+ee (3-digit
 * exponent for DOUBLE) right-justified in the whole field. */
static void fio_list_out_real(double v, int dbl) {
    char buf[64];
    char cf[16];
    double a = v < 0 ? -v : v;
    int sig = dbl ? 18 : 9;
    int width = dbl ? 25 : 16;
    int fblanks = 4;
    double lim = dbl ? 1e18 : 1e9;
    fio_putc(' ');
    if (v == 0.0 || (a >= 0.1 && a < lim)) {
        int intd = 0;
        double t = a;
        while (t >= 1.0) { t /= 10.0; intd++; }
        if (intd == 0) intd = 1;                 /* the 0 before the point */
        f77_fmt_f(v, sig - ((a < 1.0 && a != 0.0) ? 0 : intd), buf);
        (void)cf;
        if (a < 1.0 && a != 0.0 && strlen(buf) > (size_t)(sig + 2 + (v < 0))) buf[sig + 2 + (v < 0)] = 0;
        fio_field(buf, width - fblanks);
        fio_blanks(fblanks);               /* part of the field: written */
    } else {
        char *e;
        char mant[64];
        int ex;
        int ng;
        /* C's d.dddE+ee from the exact digits */
        ex = f77_fmt_e(v, sig, mant, &ng);
        sprintf(buf, "%s%c.%sE%c%02d", ng ? "-" : "", mant[0], mant + 1, ex - 1 < 0 ? '-' : '+', ex - 1 < 0 ? 1 - ex : ex - 1);
        e = strchr(buf, 'E');
        if (e && dbl) {
            /* three exponent digits */
            int n = (int)strlen(e + 2);
            if (n < 3) { memmove(e + 2 + (3 - n), e + 2, (size_t)n + 1); memset(e + 2, '0', (size_t)(3 - n)); }
        }
        fio_field(buf, width);
    }
    fio_first_item = 0;
    fio_prev_char = 0;
}

/* --- entry points called by compiled Fortran ------------------------ */

static void fio_init_units(void) {
    int i;
    if (fio_uend_init) return;
    for (i = 0; i < FIO_MAXUNIT; i++) fio_uend[i] = -1;
    fio_uend_init = 1;
}

static void fio_wr_setup(const char *fmt);
/* REC= announced by the compiler just before the statement begins. */
void f77_set_rec_rt(int rec) { fio_rec_next = rec; }

/* Position a direct-access unit at the record the statement names. */
static void fio_position(FILE *f, int unit) {
    int rec = fio_rec_next;
    fio_rec_next = 0;
    if (unit <= 0 || unit >= FIO_MAXUNIT) return;
    if (!fio_udirect[unit]) return;
    if (rec <= 0) {
        if (fio_bad()) return;
        f77e_msg("f77: a direct-access unit needs REC=\n");
        fio_exit(2);
    }
    (void)f;
    fio_ucur[unit] = rec;
}

/* --- DEFINE FILE ---------------------------------------------------------
 *
 * FORTRAN IV's direct access, as FORTRAN H does it.  DEFINE FILE
 * a(m,r,f,v): unit a holds m records of r bytes (f E, formatted, and L,
 * either) or r words (U, unformatted), reached as READ (a'n), WRITE
 * (a'n) and FIND (a'n); after each, v is the number of the record after
 * the last one reached (FIND: the one it names).  An unformatted list
 * longer than a record goes on into the next.  As H's DIOCS: a record
 * number outside 1..m is reported (IHC232I) and the statement skipped,
 * as is a READ before the data set has been written (IHC236I); the
 * first WRITE writes all m records, blanks, and then the one it names. */

/* the records the unit's file holds */
static int fio_dcount(int unit) {
    return f77d_count(unit, fio_ddof(unit), fio_urecl[unit]);
}
/* the first WRITE: every record, blank */
static void fio_dformat(int unit) {
    int recl = fio_urecl[unit];
    fio_urec_need();
    if (recl > FIO_MAXUREC) {
        f77e_msg("f77: DEFINE FILE %d: records longer than %d bytes\n", unit, FIO_MAXUREC);
        fio_exit(2);
    }
    memset(fio_urec, ' ', (size_t)recl);
    if (f77d_write(unit, fio_ddof(unit), recl, fio_udefm[unit], fio_urec, ' ') != 0) {
        f77e_msg("f77: DEFINE FILE %d: the data set could not be written\n", unit);
        fio_exit(2);
    }
}
/* the record after the last one the statement reached */
static int fio_dnext(int unit) {
    return fio_ucur[unit];
}

int f77_open(int, const char *, int, const char *, int, const char *, int,
             const char *, int, const char *, int, int, int);

/* f: 0 E, 1 U, 2 L.  A subprogram's DEFINE FILE is done at each call:
 * done again, only v changes. */
void f77_dfile_rt(int unit, int m, int r, int f, int *v) {
    fio_init_units();
    fio_udefv[unit] = v;
    if (fio_udefm[unit]) return;
    f77_open(unit, 0, 0, 0, 0, "DIRECT", 6, 0, 0, 0, 0, f == 1 ? 4 * r : r, 0);
    fio_udefm[unit] = m;
}

/* Before READ (a'n), kind 0, WRITE (a'n), 1, and FIND (a'n), 2: 1 when
 * the statement goes on, 0 when it is skipped. */
int f77_darec(int unit, int rec, int kind) {
    char t[80];
    fio_init_units();
    if (unit <= 0 || unit >= FIO_MAXUNIT || !fio_udefm[unit]) {
        f77e_msg("f77: unit %d has no DEFINE FILE\n", unit);
        fio_exit(2);
    }
    if (rec < 1 || rec > fio_udefm[unit]) {
        sprintf(t, "DIOCS - RECORD NUMBER %5d OUT OF RANGE ON UNIT %3d", rec, unit);
        fio_ihc(232, t);
        return 0;
    }
    if (kind == 2) {
        if (fio_udefv[unit]) *fio_udefv[unit] = rec;
        return 1;
    }
    if (fio_dcount(unit) == 0) {
        if (kind == 0) {
            sprintf(t, "DIOCS - READ REQUEST FOR AN UNCREATED DATA SET ON UNIT %3d", unit);
            fio_ihc(236, t);
            return 0;
        }
        fio_dformat(unit);
    }
    fio_rec_next = rec;
    return 1;
}

/* After the statement: the associated variable. */
void f77_dadone(int unit) {
    if (fio_udefv[unit]) *fio_udefv[unit] = fio_dnext(unit);
}

/* A statement's list is being transferred: a function referenced in it
 * that does I/O itself (F77 forbids it) would take over the one set of
 * statement state, and the outer statement's record was lost without a
 * word (fort370 issue 39).  Set when a statement begins and goes on to
 * its list, cleared at its end; a READ that ends at its END= or ERR=
 * goes to the label without its end, so it is not set for that. */
static void fio_enter(void) {
    if (fio_busy) {
        f77e_msg("f77: an I/O statement in a function referenced in another's I/O list\n");
        fio_exit(2);
    }
    fio_busy = 1;
}

void f77_wr_begin(int unit, const char *fmt) {
    fio_enter();
    fio_wr_enter();
    fio_init_units();
    fio_ibuf = 0;
    fio_len = 0;
    fio_unit = unit;
    fio_out = fio_resolve(unit, 1);
    if (fio_status) return;
    if (unit > 0 && unit < FIO_MAXUNIT) { fio_uunf[unit] = 0; fio_uaeof[unit] = 0; }
    fio_position(fio_out, unit);
    if (fio_status) return;
    fio_wr_setup(fmt);
}

/* --- unformatted I/O ----------------------------------------------------
 *
 * Sequential records carry a 4-byte length before and after the data
 * (gfortran's layout, so files are interchangeable with the oracle);
 * direct-access records are RECL bytes.  Items are raw bytes. */
void f77_wu_begin_rt(int unit) {
    fio_enter();
    fio_wr_enter();
    fio_init_units();
    fio_out = 0;
    fio_unit = unit;
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) {
        if (fio_bad()) return;
        f77e_msg("f77: unit %d cannot take unformatted records\n", unit);
        fio_exit(2);
    }
    fio_uunf[unit] = 1;
    fio_uaeof[unit] = 0;
    fio_position(0, unit);
    fio_urec_need();
    fio_ulen = 0;
}
void f77_wu(const void *p, int n) {
    if (n <= 0 || fio_status) return;
    if (fio_ulen + n > FIO_MAXUREC) {
        if (fio_bad()) return;
        f77e_msg("f77: unformatted record too long\n");
        fio_exit(2);
    }
    memcpy(fio_urec + fio_ulen, p, (size_t)n);
    fio_ulen += n;
}
int f77_wu_end(void) {
    int u = fio_unit;
    if (fio_status) return fio_stmt_end();
    if (fio_udirect[u]) {
        int recl = fio_urecl[u];
        int off;
        int r;
        if (fio_ulen > recl && !fio_udefm[u]) {
            if (fio_bad()) return fio_stmt_end();
            f77e_msg("f77: unformatted record longer than RECL\n");
            fio_exit(2);
        }
        /* a DEFINE FILE's list longer than a record goes on into the next */
        while ((fio_ulen < recl || fio_ulen % recl) && fio_ulen < FIO_MAXUREC) fio_urec[fio_ulen++] = 0;
        for (off = 0; off + recl <= fio_ulen; off += recl) {
            f77e_quiet = fio_rdflags & 2;
            r = f77d_write(u, fio_ddof(u), recl, fio_ucur[u], fio_urec + off, 0);
            f77e_quiet = 0;
            if (r != 0) {
                if (fio_bad()) return fio_stmt_end();
                f77e_msg("f77: unit %d: record %d was not written\n", u, fio_ucur[u]);
                fio_exit(2);
            }
            fio_ucur[u]++;
        }
        return fio_stmt_end();
    }
    f77e_quiet = fio_rdflags & 2;
    if (f77s_write(u, fio_ddof(u), fio_urec, fio_ulen) != 0 && !fio_bad()) fio_exit(2);
    f77e_quiet = 0;
    return fio_stmt_end();
}
/* flags: 1 END= present, 2 ERR=/IOSTAT= present.  0 ok, 1 eof, 2 error */
static int fio_ru_begin(int unit, int flags);
int f77_ru_begin_rt(int unit, int flags) {
    int r;
    fio_enter();
    fio_status = 0;
    fio_rdflags = flags;
    r = fio_ru_begin(unit, flags);
    return fio_begun(r);
}
static int fio_ru_begin(int unit, int flags) {
    int rc;
    int n;
    fio_init_units();
    fio_in = 0;
    fio_unit = unit;
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) {
        if (flags & 2) return 2;
        f77e_msg("f77: unit %d cannot give unformatted records\n", unit);
        fio_exit(2);
    }
    fio_uunf[unit] = 1;
    fio_position(0, unit);
    fio_urec_need();
    fio_upos = 0;
    if (fio_status) return fio_status;
    if (fio_udirect[unit]) {
        f77e_quiet = flags & 2;
        rc = f77d_read(unit, fio_ddof(unit), fio_urecl[unit], fio_ucur[unit], fio_urec);
        f77e_quiet = 0;
        if (rc == 0) { fio_ulen = fio_urecl[unit]; fio_ucur[unit]++; return 0; }
        if (flags & 2) return 2;
        f77e_msg("f77: unit %d: record %d does not exist\n", unit, fio_ucur[unit]);
        fio_exit(2);
    }
    f77e_quiet = flags & 2;
    rc = f77s_read(unit, fio_ddof(unit), fio_urec, FIO_MAXUREC, &n);
    f77e_quiet = 0;
    if (rc == 0) { fio_ulen = n; return 0; }
    if (rc == 1) {
        fio_uaeof[unit] = 1;
        if (FIO_EOF_OK(flags)) return 1;
        fio_ateof();
        fio_exit(2);
    }
    if (flags & 2) return 2;
    fio_exit(2);
    return 2;
}
void f77_ru(void *p, int n) {
    if (n <= 0 || fio_status) return;
    /* a DEFINE FILE's list longer than a record goes on into the next */
    while (fio_upos + n > fio_ulen && fio_udefm[fio_unit] &&
           fio_ulen + fio_urecl[fio_unit] <= FIO_MAXUREC &&
           f77d_read(fio_unit, fio_ddof(fio_unit), fio_urecl[fio_unit], fio_ucur[fio_unit], fio_urec + fio_ulen) == 0) {
        fio_ulen += fio_urecl[fio_unit];
        fio_ucur[fio_unit]++;
    }
    if (fio_upos + n > fio_ulen) {
        if (fio_bad()) return;
        f77e_msg("f77: unformatted READ past the end of the record\n");
        fio_exit(2);
    }
    memcpy(p, fio_urec + fio_upos, (size_t)n);
    fio_upos += n;
}
int f77_ru_end(void) { return fio_stmt_end(); }

/* BACKSPACE: back over the previous record.  Formatted: scan back to
 * the newline before it; unformatted: the trailing length word says
 * how far.  After ENDFILE the endfile record is what is backed over. */
void f77_backspace(int unit) {
    FILE *f;
    long pos;
    fio_init_units();
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) return;
    if (fio_uunf[unit]) { f77s_backspace(unit); fio_uaeof[unit] = 0; return; }
    f = fio_resolve(unit, 1);
    fflush(f);
    pos = ftell(f);
    if (fio_uaeof[unit]) { fio_uaeof[unit] = 0; return; }   /* back over the endfile record */
    if (pos <= 0) return;
    if (fio_uunf[unit]) {
        unsigned char lw[4];
        long n;
        fseek(f, pos - 4, SEEK_SET);
        if (fread(lw, 1, 4, f) != 4) { fseek(f, 0L, SEEK_SET); return; }
        n = lw[0] | (lw[1] << 8) | (lw[2] << 16) | ((long)lw[3] << 24);
        fseek(f, pos - 8 - n, SEEK_SET);
        return;
    }
    pos -= 1;                                   /* the newline ending the previous record */
    while (pos > 0) {
        int c;
        fseek(f, pos - 1, SEEK_SET);
        c = fgetc(f);
        if (c == '\n') break;
        pos -= 1;
    }
    fseek(f, pos, SEEK_SET);
}

/* WRITE into an internal file: the CHARACTER entity at buf, nrec
 * records of len bytes. */
void f77_wr_begin_int(char *buf, int len, int nrec, const char *fmt) {
    fio_enter();
    fio_wr_enter();
    fio_init_units();
    fio_out = F77_NOFILE;
    fio_unit = -1;
    fio_ibuf = buf;
    fio_ilen = len;
    fio_inrec = nrec;
    fio_irec = 0;
    fio_wr_setup(fmt);
}

static void fio_wr_setup(const char *fmt) {
    fio_reading = 0;
    fio_len = 0;
    fio_col = 0;
    fio_sp = 0;
    fio_gdepth = 0;
    fio_scale = 0;
    fio_rep = 0;
    fio_desc = 0;
    fio_first_item = 1;
    fio_prev_char = 0;
    if (fmt == 0) {
        fio_fmt_lim = -1;
        fio_listed = 1;
        fio_fmt = "";
        fio_pos = 0;
        fio_revert = -1;
        return;
    }
    fio_listed = 0;
    if (fio_fmt_use(fmt) < 0) {
        if (fio_status) return;
        fio_exit(2);
    }
    fio_pos = 0;
    fio_revert = -1;
    fio_since_data = 0;
    /* Skip the outer parenthesis; just inside it is the reversion
     * point.  (fort370: it was the parenthesis itself, so a reversion
     * made the whole format a group and its last ')' a group's end,
     * not the format's -- and where no NUL follows the format, as on
     * MVS, the next reversion read on into whatever did: READ (5,
     * '(A)') A, B, C left C blank (2026-10-16).) */
    while (fio_fmt[fio_pos] == ' ') fio_pos++;
    if (fio_fmt[fio_pos] == '(') { fio_pos++; fio_revert = fio_pos; }
}

/* fort370: A editing of a numeric item -- FORTRAN 66 and IBM keep text
 * in INTEGER and REAL variables (DATA D/1H5/), and A writes the item's
 * bytes as they lie in storage: Aw with w no larger than the item takes
 * its first w bytes, a larger w pads on the left, A alone is the item's
 * size.  fio_want() has been called and returned 'A'. */
void f77_rd_s(char *p, int len);
static void fio_hol_out(const void *item, int n) {
    const char *b = (const char *)item;
    int len = n;
    int i;
    if (fio_w > 0 && fio_w < len) len = fio_w;
    else if (fio_w > len) fio_pad(fio_w - len);
    for (i = 0; i < len; i++) fio_putc(b[i]);
    fio_consumed();
}

/* fort370: Zw, IBM's hexadecimal editing, of an item of n bytes at p,
 * as FORTRAN H's: two digits a byte, the most significant first,
 * leading zeros kept; a w wider than 2n blank-filled on the left, one
 * narrower the rightmost w digits.  The bytes are those of the item's
 * value, in whatever order the machine keeps them. */
static int fio_little(void) {
    unsigned int one = 1;
    return *(unsigned char *)&one;
}
static void fio_hex_out(const void *item, int n) {
    const unsigned char *b = (const unsigned char *)item;
    int w = fio_w > 0 ? fio_w : 2 * n;
    int i, k, x;
    if (w > 2 * n) fio_pad(w - 2 * n);
    for (i = 2 * n - (w < 2 * n ? w : 2 * n); i < 2 * n; i++) {
        k = fio_little() ? n - 1 - i / 2 : i / 2;
        x = i & 1 ? b[k] & 15 : b[k] >> 4;
        fio_putc("0123456789ABCDEF"[x]);
    }
    fio_consumed();
}

/* Zw input into an item of n bytes: blanks are zeros wherever they
 * are, the digits right-justified in the item and the leftmost lost
 * from a field too wide, and a minus sign sets the item's sign bit
 * (H reads -0000001 as 80000001). */
static void fio_hex_in(void *item, int n) {
    unsigned char v[16];
    int w = fio_w > 0 ? fio_w : 2 * n;
    int i, j, c, x, neg = 0;
    for (j = 0; j < n; j++) v[j] = 0;
    for (i = 0; i < w; i++) {
        c = fio_rch(fio_rpos + i);
        if (c == ' ') x = 0;
        else if (c == '-' || c == '+') { neg = neg || c == '-'; continue; }
        else if (c >= '0' && c <= '9') x = c - '0';
        else if (c >= 'A' && c <= 'F') x = c - 'A' + 10;
        else if (c >= 'a' && c <= 'f') x = c - 'a' + 10;
        else {
            if (fio_bad()) return;
            f77e_msg("f77: bad hexadecimal input character '%c'\n", c);
            fio_exit(2);
        }
        for (j = 0; j < n; j++) {
            v[j] = (unsigned char)((v[j] << 4) | (j + 1 < n ? v[j + 1] >> 4 : x));
        }
    }
    if (neg) v[0] |= 0x80;
    fio_rpos += w;
    for (j = 0; j < n; j++)
        ((unsigned char *)item)[fio_little() ? n - 1 - j : j] = v[j];
    fio_consumed();
}

void f77_wr_i(int v) {
    char buf[32];
    int d;
    if (fio_status) return;
    if (fio_listed) {
        sprintf(buf, "%12d", v);
        fio_puts(buf);
        fio_first_item = 0;
        fio_prev_char = 0;
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (d == 'A') { fio_hol_out(&v, (int)sizeof v); return; }
    if (d == 'Z') { fio_hex_out(&v, (int)sizeof v); return; }
    if (d == 'L') {
        if (fio_w > 1) fio_pad(fio_w - 1);
        fio_putc(v ? 'T' : 'F');
        fio_consumed();
        return;
    }
    if (fio_d > 0) {
        /* Iw.m: at least m digits, zero-filled */
        char dig[32];
        int nd;
        unsigned int u = v < 0 ? (unsigned int)(-(long)v) : (unsigned int)v;
        sprintf(dig, "%u", u);
        nd = (int)strlen(dig);
        sprintf(buf, "%s%0*d%s", v < 0 ? "-" : "", nd < fio_d ? fio_d - nd : 0, 0, dig);
        if (nd >= fio_d) sprintf(buf, "%s%s", v < 0 ? "-" : "", dig);
    } else if (fio_fmt[fio_pos - 1] == '0' && fio_fmt[fio_pos - 2] == '.' && v == 0) {
        buf[0] = 0;                        /* Iw.0 of zero: blanks */
    } else {
        sprintf(buf, "%d", v);
    }
    fio_plus(buf);
    fio_field(buf, fio_w);
    fio_consumed();
}

void f77_wr_d(double v) {
    char buf[64];
    char cf[16];
    int d;
    if (fio_status) return;
    if (fio_listed) { fio_list_out_real(v, 1); return; }
    d = fio_want();
    if (d == 0) return;
    if (d == 'A') { fio_hol_out(&v, (int)sizeof v); return; }   /* DOUBLE PRECISION text, 8 bytes */
    if (d == 'Z') { fio_hex_out(&v, (int)sizeof v); return; }
    if (d == 'I') {
        sprintf(buf, "%d", (int)v);
    } else if (d == 'F') {
        double fv = v;
        int k = fio_scale;
        while (k > 0) { fv *= 10.0; k--; }
        while (k < 0) { fv /= 10.0; k++; }
        f77_fmt_f(fv, fio_d, buf);
        (void)cf;
        fio_plus(buf);
        fio_drop_zero(buf, fio_w);
    } else if (d == 'G') {
        /* Gw.d: F form when 0.1 <= |v| < 10^d, else E. The F form
         * occupies w-4 columns and is followed by four blanks. */
        double a = v < 0 ? -v : v;
        double lim = 1.0;
        int i;
        int use_f = 0;
        int nd = fio_d > 0 ? fio_d : 1;
        for (i = 0; i < nd; i++) lim *= 10.0;
        if (a == 0.0 || (a >= 0.1 && a < lim)) use_f = 1;
        if (use_f) {
            int tb = fio_e > 0 ? fio_e + 2 : 4;
            int fw = fio_w >= tb ? fio_w - tb : fio_w;
            int k = 0;
            double t = a;
            if (t >= 1.0) {
                while (t >= 10.0 && k < nd) { t /= 10.0; k++; }
                k++;
            }
            f77_fmt_f(v, nd - k > 0 ? nd - k : 0, buf);
            fio_plus(buf);
            fio_drop_zero(buf, fw);
            fio_field(buf, fw);
            fio_blanks(fio_w >= tb ? tb : 0);
            fio_consumed();
            return;
        }
        fio_efmt(buf, sizeof buf, v, nd, 'E');
        fio_plus(buf);
        fio_drop_zero(buf, fio_w);
    } else if (d == 'E' || d == 'D') {
        fio_efmt(buf, sizeof buf, v, fio_d, d);
        fio_plus(buf);
        fio_drop_zero(buf, fio_w);
    } else {
        fio_efmt(buf, sizeof buf, v, 6, 'E');
    }
    fio_field(buf, fio_w);
    fio_consumed();
}

void f77_wr_r(float v) {
    if (fio_status) return;
    if (fio_listed) { fio_list_out_real((double)v, 0); return; }
    if (fio_want() == 'A') { fio_hol_out(&v, (int)sizeof v); return; }   /* REAL text, 4 bytes */
    if (fio_want() == 'Z') { fio_hex_out(&v, (int)sizeof v); return; }
    f77_wr_d((double)v);
}

/* A COMPLEX item: two edit descriptors, or "(re,im)" list-directed. */
/* A complex item: "(re,im)" when list-directed, right-justified as
 * gfortran does (35 columns after the blank, 53 for COMPLEX*16); two
 * items under a format.  (fort370: shared with COMPLEX*16.) */
static void fio_wr_pair(double re, double im, int dbl) {
    if (fio_status) return;
    if (fio_listed) {
        int save;
        int start0;
        fio_putc(' ');
        start0 = fio_len;
        fio_putc('(');
        save = fio_len;
        fio_list_out_real(re, dbl);
        /* trim the field to the number: drop the leading blank and the padding */
        {
            int i, j;
            int start = save;
            while (start < fio_len && fio_line[start] == ' ') start++;
            j = fio_len;
            while (j > start && fio_line[j - 1] == ' ') j--;
            for (i = 0; i < j - start; i++) fio_line[save + i] = fio_line[start + i];
            fio_len = save + (j - start);
            fio_col = fio_len;
        }
        fio_putc(',');
        save = fio_len;
        fio_list_out_real(im, dbl);
        {
            int i, j;
            int start = save;
            while (start < fio_len && fio_line[start] == ' ') start++;
            j = fio_len;
            while (j > start && fio_line[j - 1] == ' ') j--;
            for (i = 0; i < j - start; i++) fio_line[save + i] = fio_line[start + i];
            fio_len = save + (j - start);
            fio_col = fio_len;
        }
        fio_col = fio_len;
        fio_putc(')');
        /* gfortran right-justifies the pair in 35 columns after the blank */
        {
            int n = fio_len - start0;
            int pad = (dbl ? 53 : 35) - n;
            if (pad > 0 && fio_len + pad < FIO_MAXLINE - 1) {
                memmove(fio_line + start0 + pad, fio_line + start0, (size_t)n);
                memset(fio_line + start0, ' ', (size_t)pad);
                fio_len += pad;
            }
            fio_col = fio_len;
        }
        fio_first_item = 0;
        fio_prev_char = 0;
        return;
    }
    if (dbl) { f77_wr_d(re); f77_wr_d(im); }
    else { f77_wr_r((float)re); f77_wr_r((float)im); }
}
void f77_wr_c(float re, float im) { fio_wr_pair((double)re, (double)im, 0); }
void f77_wr_z(double re, double im) { fio_wr_pair(re, im, 1); }

void f77_wr_a(const char *s, int len) {
    int d;
    int i;
    if (fio_status) return;
    if (fio_listed) {
        /* List-directed: the record's leading blank, then character
         * items run together with no separator (gfortran's layout). */
        if (fio_first_item || !fio_prev_char) fio_putc(' ');
        for (i = 0; i < len; i++) fio_putc(s[i]);
        fio_first_item = 0;
        fio_prev_char = 1;
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (fio_w > 0 && fio_w < len) len = fio_w;
    else if (fio_w > len) fio_pad(fio_w - len);
    for (i = 0; i < len; i++) fio_putc(s[i]);
    fio_consumed();
}

void f77_wr_l(int v) {
    int d;
    if (fio_status) return;
    if (fio_listed) {
        fio_putc(' ');
        fio_putc(v ? 'T' : 'F');
        fio_first_item = 0;
        fio_prev_char = 0;
        return;
    }
    d = fio_want();
    if (d == 0) { return; }
    if (d == 'Z') { fio_hex_out(&v, (int)sizeof v); return; }
    if (fio_w > 1) fio_pad(fio_w - 1);
    fio_putc(v ? 'T' : 'F');
    fio_consumed();
}

/* Finish the record: emit any trailing literal text, but stop at the
 * first data descriptor that has no item to feed it. */
int f77_wr_end(void) {
    /* A data descriptor with repeats left (15A1 with fewer than 15
     * items) wants the next item itself: the record ends there, and
     * the literal after the group is not written.  Draining from a
     * fresh descriptor wrote it -- ADDAD's histogram bars, 4('!',15A1),
     * ended in a '!' that VS FORTRAN and gfortran do not write. */
    if (!fio_status && !fio_listed && !(fio_desc && fio_rep > 0)) {
        /* Run the format out to its end or the next data descriptor
         * with no reversion: a WRITE with no items and a format ending
         * in a group, `3(/)`, reverted to that group for ever. */
        fio_draining = 1;
        fio_desc = 0;
        fio_rep = 0;
        fio_next_desc();
        fio_draining = 0;
    }
    if (!fio_status) fio_flush_line();
    fio_len = 0;
    fio_ibuf = 0;
    return fio_stmt_end();
}

/* Unit 6, for the error monitor: opened as a WRITE would open it. */
FILE *fio_errfile(void) __asm__("F77ERRFL");
FILE *fio_errfile(void) {
    FILE *f;
    int fl = fio_rdflags;
    fio_init_units();
    fio_rdflags = 0;                     /* not the statement's own unit */
    f = fio_resolve(6, 1);
    fio_rdflags = fl;
    return f;
}

/* ENDFILE: the file ends here; a READ past this point sees end of
 * file until a WRITE moves the end. */
void f77_endfile(int unit) {
    FILE *f;
    fio_init_units();
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) return;
    if (fio_uunf[unit]) { f77s_endfile(unit, fio_ddof(unit)); fio_uaeof[unit] = 1; return; }
    if (fio_ufile[unit]) { fclose(fio_ufile[unit]); fio_ufile[unit] = 0; }   /* the file ends here; a READ now sees its end */
    fio_uaeof[unit] = 1;
}

/* PAUSE [n | 'text']: report and continue (there is no operator). */
void f77_pause(const char *s, int len) {
    f77_flush_std();
    fprintf(stderr, "PAUSE %.*s\n", len, s);
}

/* --- formatted input ------------------------------------------------- */

/* Copy the next `w` columns of the record into `buf` with every blank
 * squeezed out (F77's default BLANK='NULL' for preconnected units: a
 * blank is no character at all, and an all-blank field is zero).
 * Columns past the end of the record read as blanks. */
static void fio_field_in(char *buf, int w) {
    int i;
    int c;
    int n = 0;
    int seen = 0;
    for (i = 0; i < w; i++) {
        c = fio_rch(fio_rpos + i);
        if (c == ' ' || c == '\t') {
            /* BZ: a blank after the first nonblank is a zero */
            if (fio_bz && seen && n < FIO_MAXLINE - 1) buf[n++] = '0';
            continue;
        }
        seen = 1;
        if (n < FIO_MAXLINE - 1) buf[n++] = (char)c;
    }
    buf[n] = 0;
    fio_rpos += w;
}

/* A character that is no digit where one belongs in a numeric field:
 * the statement's error with ERR= or IOSTAT= (1); without, FORTRAN H's
 * IHC215I, and it counts as a zero, as H's does. */
static int fio_nodigit(int c) {
    char t[64];
    if (fio_bad()) return 1;
    sprintf(t, "CONVERT - ILLEGAL   DECIMAL   CHARACTER %c", c);
    fio_ihc(215, t);
    return 0;
}

static int fio_in_int(int w) {
    char buf[FIO_MAXLINE];
    int i;
    fio_field_in(buf, w);
    if (!buf[0]) return 0;
    for (i = buf[0] == '+' || buf[0] == '-'; buf[i]; i++)
        if (!fio_isdigit(buf[i])) {
            if (fio_nodigit(buf[i])) return 0;
            buf[i] = '0';
        }
    return (int)strtol(buf, 0, 10);
}

static int fio_in_logical(int w) {
    char buf[FIO_MAXLINE];
    int i = 0;
    fio_field_in(buf, w);
    if (buf[i] == '.') i++;
    if (buf[i] == 'T' || buf[i] == 't') return 1;
    if (buf[i] == 'F' || buf[i] == 'f') return 0;
    if (buf[i] == 0) return 0;             /* all-blank field */
    if (fio_bad()) return 0;
    /* with neither ERR= nor IOSTAT=, as FORTRAN H reads it: by the
     * first T or F in the field, .FALSE. without one */
    for (; buf[i]; i++) {
        if (buf[i] == 'T' || buf[i] == 't') return 1;
        if (buf[i] == 'F' || buf[i] == 'f') return 0;
    }
    return 0;
}

/* F/E/D/G input.  The field is normalised into one string that strtod
 * parses in a single call -- building the string rather than scaling
 * the value keeps the conversion correctly rounded, which is what lets
 * the digits match a reference Fortran after formatting.
 *
 * Rules folded in: D/Q exponent letters mean E; a bare +/- after the
 * mantissa starts an exponent ('1.5+3'); a field with no decimal point
 * has its rightmost `d` mantissa digits taken as fractional; the kP
 * scale factor divides by 10^k, but only when the field itself has no
 * exponent. */
static double fio_in_real(int w, int d) {
    char raw[FIO_MAXLINE];
    char mant[FIO_MAXLINE];     /* mantissa digits only, no sign, no point */
    char num[FIO_MAXLINE + 16];
    int i;
    int n;
    int neg = 0;
    int has_point = 0;
    int has_exp = 0;
    int pfrac = 0;              /* mantissa digits after the point so far */
    int expv = 0;
    int esign = 1;
    int intlen;
    int k;

    fio_field_in(raw, w);
    if (!raw[0]) return 0.0;

    i = 0;
    if (raw[i] == '+') i++;
    else if (raw[i] == '-') { neg = 1; i++; }

    n = 0;
    for (; raw[i] && !has_exp; i++) {
        int c = raw[i];
        if (c == '.' && !has_point) { has_point = 1; continue; }
        if (fio_isdigit(c)) {
            if (n < FIO_MAXLINE - 1) mant[n++] = (char)c;
            if (has_point) pfrac++;
            continue;
        }
        if (c == 'E' || c == 'e' || c == 'D' || c == 'd' ||
            c == 'Q' || c == 'q') {
            has_exp = 1;
            if (raw[i + 1] == '+') i++;
            else if (raw[i + 1] == '-') { esign = -1; i++; }
            continue;
        }
        if (c == '+' || c == '-') {         /* bare signed exponent */
            has_exp = 1;
            if (c == '-') esign = -1;
            continue;
        }
        if (fio_nodigit(c)) return 0.0;
        if (n < FIO_MAXLINE - 1) mant[n++] = '0';
        if (has_point) pfrac++;
    }
    if (has_exp) {
        for (; raw[i]; i++) {
            if (!fio_isdigit(raw[i]) && fio_nodigit(raw[i])) return 0.0;
            expv = expv * 10 + (fio_isdigit(raw[i]) ? raw[i] - '0' : 0);
        }
        expv = expv * esign;
    }
    mant[n] = 0;
    if (n == 0) return 0.0;

    /* Where does the point go?  Explicit point: pfrac digits are
     * fractional.  No point: the rightmost d are. */
    intlen = has_point ? n - pfrac : n - d;
    if (!has_exp) expv = expv - fio_scale;

    k = 0;
    if (neg) num[k++] = '-';
    if (intlen <= 0) {
        num[k++] = '0';
        num[k++] = '.';
        for (i = intlen; i < 0; i++) num[k++] = '0';
        for (i = 0; i < n; i++) num[k++] = mant[i];
    } else {
        for (i = 0; i < intlen && i < n; i++) num[k++] = mant[i];
        num[k++] = '.';
        for (; i < n; i++) num[k++] = mant[i];
    }
    sprintf(num + k, "E%d", expv);
    return fio_strtod(num);
}

/* --- list-directed input --------------------------------------------- */

/* Next list-directed value into fio_ltok.  Returns 0 with the token
 * filled, or 1 for the `/` terminator.  Handles r*c repeats and value
 * lists spanning records.  Null values (`1,,3`) are refused honestly
 * rather than mis-assigned. */
/* List-directed input tokens (13.6).  Values are separated by blanks,
 * a comma (with optional blanks), a slash (which ends the statement),
 * or the end of a record; two separators with nothing between them,
 * or a leading comma, are a NULL value, which leaves the item as it
 * was; r*c is c repeated r times and r* is r nulls.  A quoted constant
 * may hold blanks, commas and slashes, doubles its quote, and may
 * continue onto the next record.  Returns 0 with the token in fio_ltok
 * (fio_l_quoted says whether it was quoted), 1 for the slash, 2 for a
 * null value. */
static int fio_l_nulls;      /* nulls still owed by r* */
static int fio_l_after;      /* a value has been taken since the last separator */
static int fio_l_quoted;

static int fio_list_tok(void) {
    int c;
    int n;

    if (fio_l_nulls > 0) { fio_l_nulls--; return 2; }
    if (fio_l_pending > 0) { fio_l_pending--; return 0; }

    for (;;) {
        if (fio_rpos >= fio_rlen) { if (fio_next_record()) return 1; continue; }
        c = fio_rec[fio_rpos];
        if (c == ' ' || c == '\t') { fio_rpos++; continue; }
        if (c == ',') {
            fio_rpos++;
            if (!fio_l_after) return 2;          /* null value */
            fio_l_after = 0;
            continue;
        }
        break;
    }
    if (c == '/') { fio_rpos++; return 1; }

    n = 0;
    fio_l_quoted = 0;
    if (c == '\'' || c == '"') {
        int q = c;
        fio_l_quoted = 1;
        fio_rpos++;
        for (;;) {
            if (fio_rpos >= fio_rlen) { if (fio_next_record()) return 1; continue; }   /* continues on the next record */
            c = fio_rec[fio_rpos++];
            if (c == q) {
                if (fio_rpos < fio_rlen && fio_rec[fio_rpos] == q) { fio_rpos++; }
                else break;
            }
            if (n < (int)sizeof fio_ltok - 1) fio_ltok[n++] = (char)c;
        }
        fio_ltok[n] = 0;
        fio_l_after = 1;
        return 0;
    }
    while (fio_rpos < fio_rlen) {
        c = fio_rec[fio_rpos];
        if (c == '(') {
            /* A complex constant, ( re , im ): blanks anywhere inside,
             * and it may continue on the next record; taken whole,
             * blanks dropped, through its closing parenthesis, for
             * f77_rd_c to split at the comma.  (FCVS FM906 writes
             * "( 2.5 , 3.5 )" and "(1.0        ," / "   2.0)".) */
            for (;;) {
                if (fio_rpos >= fio_rlen) { if (fio_next_record()) return 1; continue; }
                c = fio_rec[fio_rpos++];
                if (c == ' ' || c == '\t') continue;
                if (n < (int)sizeof fio_ltok - 1) fio_ltok[n++] = (char)c;
                if (c == ')') break;
            }
            break;
        }
        if (c == ' ' || c == '\t' || c == ',' || c == '/') break;
        if (n < (int)sizeof fio_ltok - 1) fio_ltok[n++] = (char)c;
        fio_rpos++;
    }
    fio_ltok[n] = 0;
    fio_l_after = 1;

    /* r*value, or r* for r nulls: unsigned repeat count, then a star. */
    n = 0;
    while (fio_isdigit(fio_ltok[n])) n++;
    if (n > 0 && fio_ltok[n] == '*') {
        int r = (int)strtol(fio_ltok, 0, 10);
        if (r == 0) {
            if (fio_bad()) return 1;
            f77e_msg("f77: zero repeat count in list-directed input\n");
            fio_exit(2);
        }
        if (fio_ltok[n + 1] == 0) { fio_l_nulls = r - 1; return 2; }
        if (r > 1) fio_l_pending = r - 1;
        memmove(fio_ltok, fio_ltok + n + 1, strlen(fio_ltok + n + 1) + 1);
    }
    return 0;
}

/* fort370: is the value a number?  Asked only for ERR= and IOSTAT=,
 * whose error it is when it is not (1). */
static int fio_list_nan(int real) {
    const char *t = fio_ltok;
    int n = 0;
    if ((fio_rdflags & 10) != 10) return 0;
    if (*t == '+' || *t == '-') t++;
    while (fio_isdigit(*t)) { t++; n++; }
    if (real) {
        if (*t == '.') { t++; while (fio_isdigit(*t)) { t++; n++; } }
        if (n && *t) {
            int e = 0;
            if (*t == 'E' || *t == 'e' || *t == 'D' || *t == 'd' || *t == 'Q' || *t == 'q') { t++; e = 1; }
            if (*t == '+' || *t == '-') { t++; e = 1; }
            if (!e || !fio_isdigit(*t)) return fio_bad();
            while (fio_isdigit(*t)) t++;
        }
    }
    if (n == 0 || *t) return fio_bad();
    return 0;
}

static double fio_list_real(void) {
    char num[sizeof fio_ltok];
    int i;
    for (i = 0; fio_ltok[i]; i++) {
        int c = fio_ltok[i];
        if (c == 'D' || c == 'd' || c == 'Q' || c == 'q') c = 'E';
        num[i] = (char)c;
    }
    num[i] = 0;
    return fio_strtod(num);
}

/* --- READ entry points ------------------------------------------------ */

/* Begin a READ.  Returns 1 at end of file when the statement carries
 * END= or IOSTAT= (has_end); without, end of file is fatal here.  The first
 * record is fetched now, which is what makes the read-until-EOF idiom
 * (`READ (5, *, END=99) X` in a loop) work; an end of file in the
 * middle of the list is fio_next_record's, and f77_rd_end returns it. */
static int fio_rd_setup(const char *fmt, int has_end);
/* a READ that goes to its END= or ERR= has no list and no end */
static int fio_rd_done(int r) {
    return fio_begun(r);
}
int f77_rd_begin(int unit, const char *fmt, int has_end) {
    fio_enter();
    fio_init_units();
    fio_ibuf = 0;
    fio_status = 0;
    fio_rdflags = has_end;
    fio_unit = unit;
    fio_in = fio_resolve(unit, 0);
    if (fio_status) return fio_rd_done(2);
    if (unit > 0 && unit < FIO_MAXUNIT) fio_uunf[unit] = 0;
    fio_position(fio_in, unit);
    if (fio_status) return fio_rd_done(2);
    fio_bz = (unit > 0 && unit < FIO_MAXUNIT) ? fio_ubz[unit] : 0;
    return fio_rd_done(fio_rd_setup(fmt, has_end));
}

int f77_rd_begin_int(char *buf, int len, int nrec, const char *fmt, int has_end) {
    fio_enter();
    fio_init_units();
    fio_in = F77_NOFILE;
    fio_unit = -1;
    fio_ibuf = buf;
    fio_ilen = len;
    fio_inrec = nrec;
    fio_irec = 0;
    return fio_rd_done(fio_rd_setup(fmt, has_end));
}

static int fio_rd_setup(const char *fmt, int has_end) {
    if (fio_unit <= 0) fio_bz = 0;
    fio_l_nulls = 0;
    fio_l_after = 0;
    fio_l_quoted = 0;
    fio_reading = 1;
    fio_status = 0;
    fio_rdflags = has_end;
    fio_ldone = 0;
    fio_l_pending = 0;
    fio_gdepth = 0;
    fio_scale = 0;
    fio_rep = 0;
    fio_desc = 0;
    fio_len = 0;
    fio_listed = (fmt == 0);
    fio_fmt = "";
    fio_pos = 0;
    fio_revert = -1;
    fio_since_data = 0;
    if (fio_listed) fio_fmt_lim = -1;
    if (!fio_listed && fio_fmt_use(fmt) < 0) {
        fio_reading = 0;
        if (has_end & 2) return 2;
        fio_exit(2);
    }
    if (!fio_listed) {
        while (fio_fmt[fio_pos] == ' ') fio_pos++;
        if (fio_fmt[fio_pos] == '(') { fio_pos++; fio_revert = fio_pos; }   /* inside it: see fio_wr_setup's */
    }
    if (fio_getrec()) {
        fio_reading = 0;
        if (fio_status) return fio_status;
        if (FIO_EOF_OK(has_end)) return 1;
        fio_ateof();
        fio_exit(2);
    }
    return 0;
}

/* INTEGER and LOGICAL targets share TY_INT in the compiler, so both
 * arrive here; the format descriptor (or the token's first character,
 * list-directed) says which conversion applies. */
void f77_rd_i(int *p) {
    int d;
    int v;
    if (fio_status) return;
    if (fio_listed) {
        int c0;
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        c0 = fio_ltok[0];
        if (c0 == '.' || c0 == 'T' || c0 == 't' || c0 == 'F' || c0 == 'f') {
            int i = (c0 == '.') ? 1 : 0;
            *p = (fio_ltok[i] == 'T' || fio_ltok[i] == 't') ? 1 : 0;
            return;
        }
        if (fio_list_nan(0)) return;
        *p = (int)strtol(fio_ltok, 0, 10);
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (d == 'L') v = fio_in_logical(fio_w);
    else if (d == 'I') v = fio_in_int(fio_w);
    else if (d == 'A') { f77_rd_s((char *)p, (int)sizeof *p); return; }   /* text into an INTEGER */
    else if (d == 'Z') { fio_hex_in(p, (int)sizeof *p); return; }
    else v = (int)fio_in_real(fio_w, fio_d);
    if (fio_status) return;
    *p = v;
    fio_consumed();
}

/* fort370: an INTEGER*2 or LOGICAL*1 item, n bytes of storage (issue
 * 10).  A editing takes and gives its n bytes as they lie in storage,
 * as FORTRAN H's does: A2 of an INTEGER*2 is its two characters.  Any
 * other descriptor reads a fullword and keeps its low n bytes, a
 * halfword sign extended -- H keeps 4464 of 70000. */
void f77_rd_in(void *p, int n) {
    int t;
    if (fio_status) return;
    if (!fio_listed && fio_want() == 'A') { f77_rd_s((char *)p, n); return; }
    if (!fio_listed && fio_want() == 'Z') { fio_hex_in(p, n); return; }
    t = n == 2 ? *(short *)p : *(unsigned char *)p;     /* a null value leaves it */
    f77_rd_i(&t);
    if (n == 2) *(short *)p = (short)t;
    else *(unsigned char *)p = (unsigned char)t;
}

void f77_wr_i(int v);
void f77_wr_in(int v, int n) {
    if (fio_status) return;
    if (!fio_listed && (fio_want() == 'A' || fio_want() == 'Z')) {
        short h = (short)v;
        unsigned char c = (unsigned char)v;
        if (fio_want() == 'Z') fio_hex_out(n == 2 ? (void *)&h : (void *)&c, n);
        else if (n == 2) fio_hol_out(&h, 2);
        else fio_hol_out(&c, 1);
        return;
    }
    f77_wr_i(v);
}

void f77_rd_d(double *p) {
    int d;
    double v;
    if (fio_status) return;
    if (fio_listed) {
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        if (fio_list_nan(1)) return;
        *p = fio_list_real();
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (d == 'I') v = (double)fio_in_int(fio_w);
    else if (d == 'A') { f77_rd_s((char *)p, (int)sizeof *p); return; }   /* text into a DOUBLE PRECISION */
    else if (d == 'Z') { fio_hex_in(p, (int)sizeof *p); return; }
    else if (d == 'L') {
        if (fio_bad()) return;
        f77e_msg("f77: %c editing does not match a numeric READ item\n", d);
        fio_exit(2);
    }
    else v = fio_in_real(fio_w, fio_d);
    if (fio_status) return;
    *p = v;
    fio_consumed();
}

void f77_rd_r(float *p) {
    int d;
    float v;
    if (fio_status) return;
    if (fio_listed) {
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        if (fio_list_nan(1)) return;
        fio_rd_short = 1;
        *p = (float)fio_list_real();
        fio_rd_short = 0;
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (d == 'I') v = (float)fio_in_int(fio_w);
    else if (d == 'A') { f77_rd_s((char *)p, (int)sizeof *p); return; }   /* text into a REAL */
    else if (d == 'Z') { fio_hex_in(p, (int)sizeof *p); return; }
    else if (d == 'L') {
        if (fio_bad()) return;
        f77e_msg("f77: %c editing does not match a numeric READ item\n", d);
        fio_exit(2);
    }
    else { fio_rd_short = 1; v = (float)fio_in_real(fio_w, fio_d); fio_rd_short = 0; }
    if (fio_status) return;
    *p = v;
    fio_consumed();
}

/* CHARACTER input.  Aw: w > len takes the rightmost len characters,
 * w < len left-justifies and blank-fills; a bare A uses len.  Blanks
 * are data here, not squeezed.  List-directed: a quoted token (with
 * '' as the embedded quote) or an unquoted one. */
void f77_rd_s(char *p, int len) {
    int d;
    int w;
    int i;
    if (fio_status) return;
    if (fio_listed) {
        int n;
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        n = (int)strlen(fio_ltok);
        for (i = 0; i < len; i++) p[i] = i < n ? fio_ltok[i] : ' ';
        return;
    }
    d = fio_want();
    if (d == 0) return;
    if (d != 'A') {
        if (fio_bad()) return;
        f77e_msg("f77: %c editing does not match a CHARACTER READ item\n", d);
        fio_exit(2);
    }
    w = fio_w > 0 ? fio_w : len;
    if (w >= len) {
        int skip = w - len;
        for (i = 0; i < len; i++) {
            int c = fio_rch(fio_rpos + skip + i);
            p[i] = (char)c;
        }
    } else {
        for (i = 0; i < len; i++) {
            int c = i < w ? fio_rch(fio_rpos + i) : ' ';
            p[i] = (char)c;
        }
    }
    fio_rpos += w;
    fio_consumed();
}

/* COMPLEX input: two edit descriptors, or "(re, im)" list-directed. */
void f77_rd_c(float *p) {
    if (fio_status) return;
    if (fio_listed) {
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        if (fio_ltok[0] == '(') {
            /* ( re , im ): the tokenizer took it whole, through the
             * closing parenthesis, blanks dropped. */
            float re, im;
            char *comma;
            char *close;
            close = strchr(fio_ltok, ')');
            if (close) *close = 0;
            comma = strchr(fio_ltok + 1, ',');
            if (comma) *comma = 0;
            memmove(fio_ltok, fio_ltok + 1, strlen(fio_ltok + 1) + 1);
            if (fio_list_nan(1)) return;
            re = (float)fio_list_real();
            im = 0.0f;
            if (comma) {
                strcpy(fio_ltok, comma + 1);
                if (fio_list_nan(1)) return;
                im = (float)fio_list_real();
            }
            p[0] = re;
            p[1] = im;
            return;
        }
        if (fio_list_nan(1)) return;
        p[0] = (float)fio_list_real();
        p[1] = 0.0f;
        return;
    }
    f77_rd_r(p);
    f77_rd_r(p + 1);
}

/* fort370: COMPLEX*16, as COMPLEX in doubles */
void f77_rd_z(double *p) {
    if (fio_status) return;
    if (fio_listed) {
        int t;
        if (fio_ldone) return;
        t = fio_list_tok();
        if (t == 1) { fio_ldone = 1; return; }
        if (t == 2) return;
        if (fio_ltok[0] == '(') {
            double re, im;
            char *comma;
            char *close;
            close = strchr(fio_ltok, ')');
            if (close) *close = 0;
            comma = strchr(fio_ltok + 1, ',');
            if (comma) *comma = 0;
            memmove(fio_ltok, fio_ltok + 1, strlen(fio_ltok + 1) + 1);
            if (fio_list_nan(1)) return;
            re = fio_list_real();
            im = 0.0;
            if (comma) {
                strcpy(fio_ltok, comma + 1);
                if (fio_list_nan(1)) return;
                im = fio_list_real();
            }
            p[0] = re;
            p[1] = im;
            return;
        }
        if (fio_list_nan(1)) return;
        p[0] = fio_list_real();
        p[1] = 0.0;
        return;
    }
    f77_rd_d(p);
    f77_rd_d(p + 1);
}

int f77_rd_end(void) {
    fio_reading = 0;
    fio_ibuf = 0;
    return fio_stmt_end();
}

/* --- NAMELIST --------------------------------------------------------- */

/* fort370: READ (u, name) and WRITE (u, name) of a NAMELIST group, as
 * FORTRAN H has them (fort370 issue 4).  The compiler calls
 *
 *     f77_nml_begin(unit, group, glen, reading, flags)
 *     f77_nml_dim(lo, extent)          -- per dimension, before an array
 *     f77_nml_item(name, nlen, code, addr, elen, nelem)   -- per item
 *     r = f77_nml_end()                -- 0, 1 end of file, 2 error
 *
 * Item codes: 1 INTEGER, 2 REAL, 3 DOUBLE PRECISION, 4 COMPLEX,
 * 5 COMPLEX*16, 6 LOGICAL, 7 CHARACTER (elen its length).
 *
 * WRITE writes FORTRAN H's layout: a record " &GROUP", then the items
 * as NAME=value,value,... packed into records, a NAME= or a value with
 * its comma never split, and " &END".  Each record begins with a
 * blank.  H fills 132 columns after it; here a record is as long as
 * the unit's records are (fio_nml_width), so a NAMELIST written to an
 * 80-byte data set can be punched, and read back.  Fields are H's:
 * INTEGER I11, REAL G15.8, DOUBLE PRECISION G23.16 with D for E,
 * zero as 0.0, COMPLEX (re,im) right-justified in 2w+3, LOGICAL T or
 * F; CHARACTER, which H has not, 'text' with each ' doubled.  The
 * digits are this runtime's own, exact.
 *
 * READ looks for &GROUP (or $GROUP) after column 1 of a record,
 * skipping the records before it, and takes what follows up to &END
 * ($END, or /): NAME=, NAME(s,...)= and values separated by commas or
 * blanks, r*value for r of them, r* or an empty place for values left
 * as they are.  It is all read and parsed at f77_nml_begin; each
 * f77_nml_item then stores its own values, so storage changes only in
 * the call that is given its address.  A name that is no item of the
 * group, a subscript out of range and too many values are errors. */

#define NML_MAXDIM 7
static int   nml_unit, nml_reading, nml_flags, nml_status;
static char  nml_grp[32];
static int   nml_ndim, nml_lo[NML_MAXDIM], nml_ext[NML_MAXDIM];
/* writing */
static char  nml_line[FIO_MAXLINE];
static int   nml_len, nml_width;
static char  nml_pend[FIO_MAXLINE];
static int   nml_npend;
/* reading: the group's text, and the assignments parsed from it */
static char *nml_text;
static int   nml_tlen, nml_tcap;
struct nml_asg { char name[32]; int nsub; int sub[NML_MAXDIM]; int first, count, used; };
struct nml_val { int start, len, rep; };          /* len 0: a null value */
static struct nml_asg *nml_asg;
static int   nml_nasg, nml_casg;
static struct nml_val *nml_val;
static int   nml_nval, nml_cval;
static char  nml_err[96];

/* The length of the unit's records, for the width of what WRITE packs
 * into them: 133 where nothing says (H's 132 columns and the blank). */
static int fio_nml_width(int unit) {
    FILE *f = unit >= 0 && unit < FIO_MAXUNIT ? fio_ufile[unit] : 0;
    int n;
    if (!f && unit == 6) f = stdout;
    if (!f || f == F77_NOFILE) return 133;
    n = f->lrecl;
    if ((f->recfm & _FILE_RECFM_TYPE) == _FILE_RECFM_V) n = n - 4;
    return n > 0 ? n : 133;
}

static void nml_record(const char *s, int n) {
    if (nml_status) return;
    fio_wrflags = nml_flags;
    f77_wr_begin(nml_unit, "(A)");
    f77_wr_a(s, n);
    nml_status = f77_wr_end();
}

static void nml_flush(void) {
    if (nml_len > 1) nml_record(nml_line, nml_len);
    nml_line[0] = ' ';
    nml_len = 1;
}

/* One unit of output: a NAME= or a value with its comma. */
static void nml_put(const char *s, int n) {
    if (nml_len > 1 && nml_len + n > nml_width) nml_flush();
    if (nml_len + n > FIO_MAXLINE) n = FIO_MAXLINE - nml_len;
    memcpy(nml_line + nml_len, s, (size_t)n);
    nml_len += n;
}

/* A value waits for the next, which says whether a comma follows it. */
static void nml_put_pending(int comma) {
    if (nml_npend < 0) return;
    if (comma) nml_pend[nml_npend++] = ',';
    nml_put(nml_pend, nml_npend);
    nml_npend = -1;
}

static void nml_value(const char *s, int n) {
    nml_put_pending(1);
    if (n > FIO_MAXLINE - 2) n = FIO_MAXLINE - 2;
    memcpy(nml_pend, s, (size_t)n);
    nml_npend = n;
}

/* A value formatted by this runtime's own editing, into buf (w wide). */
static void nml_fmt(char *buf, int w, const char *fmt, int code, const void *p) {
    f77_wr_begin_int(buf, w, 1, fmt);
    if (code == 1) f77_wr_i(*(const int *)p);
    else if (code == 2) f77_wr_r(*(const float *)p);
    else f77_wr_d(*(const double *)p);
    f77_wr_end();
    buf[w] = 0;
}

/* REAL (w 15) or DOUBLE PRECISION (w 23) as H writes it. */
static void nml_real(char *buf, double v, int dbl) {
    int w = dbl ? 23 : 15;
    int i;
    if (v == 0.0) {
        memset(buf, ' ', (size_t)w);
        memcpy(buf + 1, "0.0", 3);
        buf[w] = 0;
        return;
    }
    if (dbl) {
        nml_fmt(buf, w, "(G23.16)", 3, &v);
        for (i = 0; i < w; i++) if (buf[i] == 'E') buf[i] = 'D';
    } else {
        float r = (float)v;
        nml_fmt(buf, w, "(G15.8)", 2, &r);
    }
}

/* s without its leading blanks, and but for a zero (0.0 and its
 * padding, as H has it) its trailing ones, appended to out */
static int nml_trim_cat(char *out, int n, const char *s) {
    int a = 0, b = (int)strlen(s);
    while (a < b && s[a] == ' ') a++;
    if (!(b - a >= 3 && memcmp(s + a, "0.0", 3) == 0 && (a + 3 == b || s[a + 3] == ' ')))
        while (b > a && s[b - 1] == ' ') b--;
    memcpy(out + n, s + a, (size_t)(b - a));
    return n + (b - a);
}

void f77_nml_begin(int unit, const char *grp, int glen, int reading, int flags);
void f77_nml_dim(int lo, int ext);
void f77_nml_item(const char *name, int nlen, int code, void *addr, int elen, int nelem);
int f77_nml_end(void);

static void *nml_grow(void *p, size_t n) {
    p = realloc(p, n);
    if (!p) { f77e_msg("f77: out of storage for a NAMELIST\n"); fio_exit(2); }
    return p;
}

static void nml_text_add(const char *s, int n) {
    if (nml_tlen + n + 2 > nml_tcap) {
        int cap = nml_tcap ? nml_tcap * 2 : 4096;
        char *t;
        while (cap < nml_tlen + n + 2) cap *= 2;
        t = (char *)realloc(nml_text, (size_t)cap);
        if (!t) { f77e_msg("f77: out of storage for a NAMELIST\n"); fio_exit(2); }
        nml_text = t;
        nml_tcap = cap;
    }
    memcpy(nml_text + nml_tlen, s, (size_t)n);
    nml_tlen += n;
    nml_text[nml_tlen] = 0;
}

static void nml_fail(const char *what) {
    if (nml_status == 0) {
        nml_status = 2;
        strncpy(nml_err, what, sizeof nml_err - 1);
        nml_err[sizeof nml_err - 1] = 0;
    }
}

static int nml_namech(int c) { return isalnum((unsigned char)c) || c == '_' || c == '$' || c == '@' || c == '#'; }

/* Is the text at i a NAME= or NAME(...)= ?  Its end (past the =) in *end. */
static int nml_is_name(int i, int *end) {
    int j = i;
    if (j >= nml_tlen || !isalpha((unsigned char)nml_text[j])) return 0;
    while (j < nml_tlen && nml_namech(nml_text[j])) j++;
    while (j < nml_tlen && nml_text[j] == ' ') j++;
    if (j < nml_tlen && nml_text[j] == '(') {
        while (j < nml_tlen && nml_text[j] != ')') j++;
        if (j >= nml_tlen) return 0;
        j++;
        while (j < nml_tlen && nml_text[j] == ' ') j++;
    }
    if (j < nml_tlen && nml_text[j] == '=') { *end = j + 1; return 1; }
    return 0;
}

/* H writes a positive exponent with a blank for its sign, 0.5E 10:
 * a blank after the E or D of a number, before its digits, is a +. */
static int nml_exp_blank(int j) {
    int k;
    if (j < 2 || j + 1 >= nml_tlen) return 0;
    k = toupper((unsigned char)nml_text[j - 1]);
    if (k != 'E' && k != 'D') return 0;
    if (!isdigit((unsigned char)nml_text[j - 2]) && nml_text[j - 2] != '.') return 0;
    return isdigit((unsigned char)nml_text[j + 1]);
}

static void nml_parse(void) {
    int i = 0;
    struct nml_asg *a = 0;
    int sep = 1;                 /* a separator was the last thing seen */
    nml_nasg = 0;
    nml_nval = 0;
    while (i < nml_tlen && nml_status == 0) {
        int c = nml_text[i];
        int end;
        if (c == ' ') { i++; continue; }
        if (c == ',') {
            if (sep && a) {             /* an empty place: a null value */
                if (nml_nval >= nml_cval) {
                    nml_cval = nml_cval ? nml_cval * 2 : 64;
                    nml_val = (struct nml_val *)nml_grow(nml_val, sizeof *nml_val * (size_t)nml_cval);
                }
                nml_val[nml_nval].start = i; nml_val[nml_nval].len = 0; nml_val[nml_nval].rep = 1;
                nml_nval++; a->count++;
            }
            sep = 1;
            i++;
            continue;
        }
        if (nml_is_name(i, &end)) {
            int j = i, k = 0;
            if (nml_nasg >= nml_casg) {
                nml_casg = nml_casg ? nml_casg * 2 : 16;
                nml_asg = (struct nml_asg *)nml_grow(nml_asg, sizeof *nml_asg * (size_t)nml_casg);
            }
            a = &nml_asg[nml_nasg++];
            while (j < nml_tlen && nml_namech(nml_text[j]) && k < 31) a->name[k++] = (char)toupper((unsigned char)nml_text[j++]);
            a->name[k] = 0;
            while (j < nml_tlen && nml_namech(nml_text[j])) j++;
            while (j < nml_tlen && nml_text[j] == ' ') j++;
            a->nsub = 0;
            if (nml_text[j] == '(') {
                j++;
                for (;;) {
                    char *e;
                    long v;
                    while (nml_text[j] == ' ') j++;
                    v = strtol(nml_text + j, &e, 10);
                    if (e == nml_text + j) { nml_fail("a subscript is no integer"); return; }
                    if (a->nsub < NML_MAXDIM) a->sub[a->nsub++] = (int)v;
                    j = (int)(e - nml_text);
                    while (nml_text[j] == ' ') j++;
                    if (nml_text[j] == ',') { j++; continue; }
                    break;
                }
            }
            a->first = nml_nval;
            a->count = 0;
            a->used = 0;
            i = end;
            sep = 1;
            continue;
        }
        if (!a) { nml_fail("a value before the first NAME="); return; }
        {
            /* one value: up to a separator, outside quotes and parentheses */
            int s = i, rep = 1, depth = 0, q = 0;
            int j = i;
            while (j < nml_tlen && isdigit((unsigned char)nml_text[j])) j++;
            if (j > i && j < nml_tlen && nml_text[j] == '*') {
                rep = atoi(nml_text + i);
                if (rep <= 0) { nml_fail("a repeat count is not positive"); return; }
                s = j + 1;
            }
            j = s;
            while (j < nml_tlen) {
                int d = nml_text[j];
                if (q) { if (d == q) { if (j + 1 < nml_tlen && nml_text[j + 1] == q) j++; else q = 0; } j++; continue; }
                if (d == '\'' || d == '"') { q = d; j++; continue; }
                if (d == '(') depth++;
                else if (d == ')') depth--;
                else if (d == ' ' && nml_exp_blank(j)) nml_text[j] = '+';
                else if (depth <= 0 && (d == ',' || d == ' ')) break;
                j++;
            }
            if (nml_nval >= nml_cval) {
                nml_cval = nml_cval ? nml_cval * 2 : 64;
                nml_val = (struct nml_val *)nml_grow(nml_val, sizeof *nml_val * (size_t)nml_cval);
            }
            nml_val[nml_nval].start = s;
            nml_val[nml_nval].len = j - s;         /* r* alone: a null, r times */
            nml_val[nml_nval].rep = rep;
            nml_nval++;
            a->count++;
            i = j;
            sep = 0;
        }
    }
}

/* The group's text: from the record that starts &GROUP, after it, up
 * to &END.  Returns 1 at an end of file before or inside the group. */
static int nml_read_group(void) {
    char rec[FIO_MAXLINE];
    int in = 0;
    int glen = (int)strlen(nml_grp);
    nml_tlen = 0;
    nml_text_add("", 0);
    for (;;) {
        int r, i, n;
        r = f77_rd_begin(nml_unit, "(A)", 3);
        if (r == 1) return 1;
        if (r != 0) { nml_fail("the record could not be read"); return 0; }
        f77_rd_s(rec, FIO_MAXLINE - 1);
        f77_rd_end();
        n = FIO_MAXLINE - 1;
        while (n > 1 && rec[n - 1] == ' ') n--;
        i = 1;                                       /* column 1 is not read, as on H */
        if (!in) {
            int k;
            while (i < n && rec[i] == ' ') i++;
            if (i >= n || (rec[i] != '&' && rec[i] != '$')) continue;
            for (k = 0; k < glen; k++)
                if (i + 1 + k >= n || toupper((unsigned char)rec[i + 1 + k]) != nml_grp[k]) break;
            if (k < glen || (i + 1 + glen < n && nml_namech(rec[i + 1 + glen]))) continue;
            in = 1;
            i = i + 1 + glen;
        }
        /* look for the end in this record, outside quotes */
        {
            int j, q = 0;
            for (j = i; j < n; j++) {
                int c = rec[j];
                if (q) { if (c == q) q = 0; continue; }
                if (c == '\'' || c == '"') { q = c; continue; }
                if (c == '/' || ((c == '&' || c == '$') && j + 3 < n &&
                    toupper((unsigned char)rec[j + 1]) == 'E' && toupper((unsigned char)rec[j + 2]) == 'N' &&
                    toupper((unsigned char)rec[j + 3]) == 'D')) {
                    nml_text_add(rec + i, j - i);
                    return 0;
                }
            }
            nml_text_add(rec + i, n - i);
            nml_text_add(" ", 1);
        }
    }
}

void f77_nml_begin(int unit, const char *grp, int glen, int reading, int flags) {
    int k;
    nml_unit = unit;
    nml_reading = reading;
    nml_flags = flags;
    nml_status = 0;
    nml_ndim = 0;
    nml_err[0] = 0;
    if (glen > 31) glen = 31;
    for (k = 0; k < glen; k++) nml_grp[k] = (char)toupper((unsigned char)grp[k]);
    nml_grp[glen] = 0;
    if (!reading) {
        char hdr[40];
        hdr[0] = ' ';
        hdr[1] = '&';
        memcpy(hdr + 2, nml_grp, (size_t)glen);
        nml_record(hdr, glen + 2);
        nml_width = fio_nml_width(unit);
        if (nml_width < 20) nml_width = 20;
        if (nml_width > FIO_MAXLINE) nml_width = FIO_MAXLINE;
        nml_line[0] = ' ';
        nml_len = 1;
        nml_npend = -1;
        return;
    }
    nml_nasg = 0;
    nml_nval = 0;
    if (nml_read_group()) { nml_status = 1; return; }
    nml_parse();
}

void f77_nml_dim(int lo, int ext) {
    if (nml_ndim < NML_MAXDIM) { nml_lo[nml_ndim] = lo; nml_ext[nml_ndim] = ext; nml_ndim++; }
}

/* An INTEGER or LOGICAL element of elen bytes: 4, or 2 and 1 for
 * INTEGER*2 and LOGICAL*1. */
static int nml_get_int(const char *p, int elen) {
    if (elen == 2) return *(const short *)p;
    if (elen == 1) return (signed char)*p;
    return *(const int *)p;
}
static void nml_put_int(char *p, int elen, int v) {
    if (elen == 2) *(short *)p = (short)v;
    else if (elen == 1) *p = (char)v;
    else *(int *)p = v;
}

/* One value of the input into element p of an item. */
static void nml_store(const struct nml_val *v, int code, char *p, int elen) {
    const char *s = nml_text + v->start;
    int n = v->len;
    if (code == 6) {
        int i = 0;
        if (i < n && s[i] == '.') i++;
        if (i < n && toupper((unsigned char)s[i]) == 'T') nml_put_int(p, elen, 1);
        else if (i < n && toupper((unsigned char)s[i]) == 'F') nml_put_int(p, elen, 0);
        else nml_fail("a LOGICAL value is not T or F");
        return;
    }
    if (code == 7) {
        int i = 0, k = 0, q;
        if (n < 1 || (s[0] != '\'' && s[0] != '"')) { nml_fail("a CHARACTER value is not in quotes"); return; }
        q = s[0];
        for (i = 1; i < n; i++) {
            if (s[i] == q) { if (i + 1 < n && s[i + 1] == q) i++; else break; }
            if (k < elen) p[k++] = s[i];
        }
        while (k < elen) p[k++] = ' ';
        return;
    }
    {
        char buf[FIO_MAXLINE];
        int r;
        if (n >= FIO_MAXLINE) n = FIO_MAXLINE - 1;
        memcpy(buf, s, (size_t)n);
        buf[n] = 0;
        r = f77_rd_begin_int(buf, n, 1, 0, 3);
        if (r != 0) { nml_fail("a value could not be read"); return; }
        if (code == 1) { int iv; f77_rd_i(&iv); nml_put_int(p, elen, iv); }
        else if (code == 2) f77_rd_r((float *)p);
        else if (code == 3) f77_rd_d((double *)p);
        else if (code == 4) f77_rd_c((float *)p);
        else f77_rd_z((double *)p);
        f77_rd_end();
    }
}

void f77_nml_item(const char *name, int nlen, int code, void *addr, int elen, int nelem) {
    char nm[32];
    int k, size;
    if (nlen > 31) nlen = 31;
    for (k = 0; k < nlen; k++) nm[k] = (char)toupper((unsigned char)name[k]);
    nm[nlen] = 0;
    size = code == 2 ? 4 : code == 3 || code == 4 ? 8 : code == 5 ? 16 : elen;
    if (!nml_reading) {
        char buf[64];
        char eq[40];
        int e;
        memcpy(eq, nm, (size_t)nlen);
        eq[nlen] = '=';
        nml_put_pending(1);
        nml_put(eq, nlen + 1);
        for (e = 0; e < nelem; e++) {
            char *p = (char *)addr + (long)e * size;
            if (code == 1) { int iv = nml_get_int(p, elen); nml_fmt(buf, 11, "(I11)", 1, &iv); nml_value(buf, 11); }
            else if (code == 2) { nml_real(buf, *(float *)p, 0); nml_value(buf, 15); }
            else if (code == 3) { nml_real(buf, *(double *)p, 1); nml_value(buf, 23); }
            else if (code == 4 || code == 5) {
                char out[80], part[32];
                int n = 0, w = code == 5 ? 49 : 33, pad;
                double re = code == 5 ? ((double *)p)[0] : ((float *)p)[0];
                double im = code == 5 ? ((double *)p)[1] : ((float *)p)[1];
                out[n++] = '(';
                nml_real(part, re, code == 5);
                n = nml_trim_cat(out, n, part);
                out[n++] = ',';
                nml_real(part, im, code == 5);
                n = nml_trim_cat(out, n, part);
                out[n++] = ')';
                pad = w - n;
                if (pad > 0) { memmove(out + pad, out, (size_t)n); memset(out, ' ', (size_t)pad); n = w; }
                nml_value(out, n);
            }
            else if (code == 6) nml_value(nml_get_int(p, elen) ? "T" : "F", 1);
            else {
                char out[FIO_MAXLINE];
                int n = 0, i;
                out[n++] = '\'';
                for (i = 0; i < elen && n < FIO_MAXLINE - 3; i++) {
                    out[n++] = p[i];
                    if (p[i] == '\'') out[n++] = '\'';
                }
                out[n++] = '\'';
                nml_value(out, n);
            }
        }
        nml_ndim = 0;
        return;
    }
    if (nml_status == 0) {
        int a;
        for (a = 0; a < nml_nasg && nml_status == 0; a++) {
            struct nml_asg *g = &nml_asg[a];
            int el = 0, v;
            if (strcmp(g->name, nm) != 0) continue;
            g->used = 1;
            if (g->nsub > 0) {
                int stride = 1, d;
                if (g->nsub != nml_ndim) { nml_fail("the subscripts do not match the array"); break; }
                for (d = 0; d < g->nsub; d++) {
                    int s = g->sub[d] - nml_lo[d];
                    if (s < 0 || s >= nml_ext[d]) { nml_fail("a subscript is out of range"); break; }
                    el += s * stride;
                    stride *= nml_ext[d];
                }
                if (nml_status) break;
            }
            for (v = g->first; v < g->first + g->count && nml_status == 0; v++) {
                int r;
                for (r = 0; r < nml_val[v].rep; r++) {
                    if (el >= nelem) { nml_fail("more values than the item has elements"); break; }
                    if (nml_val[v].len > 0) nml_store(&nml_val[v], code, (char *)addr + (long)el * size, elen);
                    el++;
                }
            }
        }
    }
    nml_ndim = 0;
}

int f77_nml_end(void) {
    if (!nml_reading) {
        nml_put_pending(0);
        nml_flush();
        nml_record(" &END", 5);
        return nml_status;
    }
    if (nml_status == 0) {
        int a;
        for (a = 0; a < nml_nasg; a++)
            if (!nml_asg[a].used) {
                char m[96];
                sprintf(m, "%s is no item of the NAMELIST", nml_asg[a].name);
                nml_fail(m);
                break;
            }
    }
    if (nml_status == 1 && !(nml_flags & 1)) {
        f77e_eof(nml_unit);
        fio_exit(16);
    }
    if (nml_status == 2 && !(nml_flags & 2)) {
        f77e_msg("f77: NAMELIST &%s on unit %d: %s\n", nml_grp, nml_unit, nml_err);
        fio_exit(2);
    }
    return nml_status;
}

/* --- OPEN / CLOSE / REWIND -------------------------------------------- */

/* OPEN (u, FILE='name' [, STATUS='OLD'|'NEW'|'UNKNOWN']).
 * Sequential formatted access, the only kind this runtime does.
 *   OLD:     the file must exist ("r+", read-only "r" as fallback).
 *   NEW:     the file must NOT exist; created "w+".
 *   UNKNOWN: OLD if it exists (no truncation!), otherwise NEW.
 * An OPEN on an already-open unit closes it first. */
/* OPEN.  Returns 0, or 2 for a failure the statement can recover from
 * (ERR=/IOSTAT= present); otherwise a failure is fatal here. */
int f77_open(int unit, const char *name, int nlen,
             const char *status, int slen,
             const char *access, int alen,
             const char *form, int fmlen,
             const char *blank, int blen,
             int recl, int recoverable) {
    char nm[FIO_MAXNAME];
    int direct;
    int unf;
    int scratch;
    int i;
    int n;

    fio_init_units();
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) {
        if (recoverable) return 2;
        f77e_msg("f77: cannot OPEN unit %d\n", unit);
        fio_exit(2);
    }
    direct = (access && alen > 0 && fio_str_is(access, alen, "DIRECT"));
    unf = (form && fmlen > 0) ? fio_str_is(form, fmlen, "UNFORMATTED") : direct;
    scratch = (status && slen > 0 && fio_str_is(status, slen, "SCRATCH"));
    if (direct && recl <= 0) {
        if (recoverable) return 2;
        f77e_msg("f77: OPEN ACCESS='DIRECT' needs RECL=\n");
        fio_exit(2);
    }
    /* the DD name: FILE= without its blanks, upper case, eight
     * characters at most; a nameless or SCRATCH unit uses its own */
    strcpy(nm, "dd:");
    n = 3;
    if (nlen > 0 && name && !scratch) {
        for (i = 0; i < nlen && n < 11; i++) {
            int c = (unsigned char)name[i];
            if (c == ' ') continue;
            if (c >= 'a' && c <= 'z') c = c - 'a' + 'A';
            nm[n++] = (char)c;
        }
        nm[n] = 0;
        if (n == 3) sprintf(nm, "dd:FT%02dF001", unit);
    } else {
        sprintf(nm, "dd:FT%02dF001", unit);
    }
    if (fio_ufile[unit]) { fclose(fio_ufile[unit]); fio_ufile[unit] = 0; }
    strcpy(fio_ufname[unit], nm);
    fio_uend[unit] = -1;
    fio_uaeof[unit] = 0;
    fio_udirect[unit] = direct;
    fio_uunf[unit] = unf;
    fio_urecl[unit] = recl;
    fio_ubz[unit] = (blank && blen > 0 && fio_str_is(blank, blen, "ZERO"));
    if (f77d_close) f77d_close(unit);
    if (f77s_close) f77s_close(unit);
    fio_ucur[unit] = 1;
    return 0;
}

/* CLOSE (u [, STATUS='KEEP'|'DELETE']).  Closing a unit that is not
 * open is permitted and does nothing, as the standard says. */
void f77_close(int unit, const char *status, int slen) {
    int del;
    if (unit < 0 || unit >= FIO_MAXUNIT) return;
    if (f77d_close) f77d_close(unit);
    if (f77s_close) f77s_close(unit);
    if (!fio_ufile[unit]) { fio_ufname[unit][0] = 0; return; }   /* OPENed, never used, or records only */
    del = (status && slen > 0 && fio_str_is(status, slen, "DELETE"));
    if (status && slen > 0 && !del && !fio_str_is(status, slen, "KEEP")) {
        f77e_msg("f77: CLOSE STATUS value is not supported\n");
        fio_exit(2);
    }
    fclose(fio_ufile[unit]);
    fio_ufile[unit] = 0;
    fio_uend[unit] = -1;
    (void)del;                                  /* a DD's data set is the job's to keep or delete */
    fio_ufname[unit][0] = 0;
}

/* --- INQUIRE ------------------------------------------------------------
 *
 * f77_inquire looks the unit (or file) up and remembers what it found;
 * f77_inq then fills one specifier by code.  Values for an unconnected
 * unit follow gfortran: 'UNDEFINED' for ACCESS/FORM/BLANK, 'UNKNOWN'
 * for the yes/no ones, and the INTEGER ones unchanged. */
static int  inq_unit;        /* -1 none */
static int  inq_exist;
static int  inq_opened;
static char inq_name[FIO_MAXNAME];
static int  inq_named;
static int  inq_direct;
static int  inq_unf;
static int  inq_recl;
static long inq_nextrec;
static int  inq_bz;

static void inq_ddname(char *dd, const char *file, int flen) {
    int i;
    int n;
    strcpy(dd, "dd:");
    n = 3;
    for (i = 0; i < flen && n < 11; i++) {
        int c = (unsigned char)file[i];
        if (c == ' ') continue;
        if (c >= 'a' && c <= 'z') c = c - 'a' + 'A';
        dd[n++] = (char)c;
    }
    dd[n] = 0;
}

int f77_inquire(int unit, const char *file, int flen) {
    int i;
    fio_init_units();
    inq_unit = -1; inq_exist = 0; inq_opened = 0; inq_name[0] = 0; inq_named = 0;
    inq_direct = 0; inq_unf = 0; inq_recl = 0; inq_nextrec = 0; inq_bz = 0;
    if (file && flen > 0) {
        char dd[16];
        inq_ddname(dd, file, flen);
        strcpy(inq_name, dd + 3);
        inq_named = 1;
        for (i = 1; i < FIO_MAXUNIT; i++) {
            if (fio_ufname[i][0] && strcmp(fio_ufname[i], dd) == 0) { inq_opened = 1; inq_unit = i; break; }
        }
        if (inq_opened) { inq_exist = 1; unit = inq_unit; }
        else {
            /* the DD exists when it can be opened; an unwritten one opens
             * for output (and stays empty) */
            FILE *f;
            f = fopen(dd, "r");
            if (!f) f = fopen(dd, "w");
            if (f) { inq_exist = 1; fclose(f); }
            return 0;
        }
    } else {
        if (unit < 0 || unit >= FIO_MAXUNIT) { inq_exist = 0; return 0; }
        inq_exist = 1;
        inq_unit = unit;
        if (unit == 5 || unit == 6 || unit == 0) {
            inq_opened = 1;
            strcpy(inq_name, unit == 5 ? "FT05F001" : unit == 6 ? "FT06F001" : "SYSTERM");
            inq_named = 0;
            return 0;
        }
        if (!fio_ufname[unit][0]) { inq_opened = 0; return 0; }
        inq_opened = 1;
        strcpy(inq_name, fio_ufname[unit] + 3);
        inq_named = 1;
    }
    inq_direct = fio_udirect[unit];
    inq_unf = fio_uunf[unit];
    inq_recl = fio_urecl[unit];
    inq_bz = fio_ubz[unit];
    if (inq_direct) inq_nextrec = fio_ucur[unit] > 0 ? fio_ucur[unit] : 1;
    return 0;
}

static void inq_put_s(char *p, int len, const char *v) {
    int n = (int)strlen(v);
    int i;
    for (i = 0; i < len; i++) p[i] = i < n ? v[i] : ' ';
}

void f77_inq(int code, void *p, int len) {
    int *ip = (int *)p;
    char *cp = (char *)p;
    switch (code) {
    case 1: *ip = inq_exist; break;
    case 2: *ip = inq_opened; break;
    case 3: if (inq_opened || inq_unit >= 0) *ip = inq_unit; else *ip = -1; break;
    case 4: *ip = inq_opened ? inq_named : 0; break;
    case 5: if (inq_opened && inq_named) inq_put_s(cp, len, inq_name); break;
    case 6: inq_put_s(cp, len, !inq_opened ? "UNDEFINED" : inq_direct ? "DIRECT" : "SEQUENTIAL"); break;
    case 7: inq_put_s(cp, len, !inq_opened ? "UNKNOWN" : inq_direct ? "NO" : "YES"); break;
    case 8: inq_put_s(cp, len, !inq_opened ? "UNKNOWN" : inq_direct ? "YES" : "NO"); break;
    case 9: inq_put_s(cp, len, !inq_opened ? "UNDEFINED" : inq_unf ? "UNFORMATTED" : "FORMATTED"); break;
    case 10: inq_put_s(cp, len, !inq_opened ? "UNKNOWN" : inq_unf ? "NO" : "YES"); break;
    case 11: inq_put_s(cp, len, !inq_opened ? "UNKNOWN" : inq_unf ? "YES" : "NO"); break;
    case 12: if (inq_opened && inq_direct) *ip = inq_recl; break;
    case 13: if (inq_opened && inq_direct) *ip = (int)inq_nextrec; break;
    case 14: inq_put_s(cp, len, (!inq_opened || inq_unf) ? "UNDEFINED" : inq_bz ? "ZERO" : "NULL"); break;
    default: break;
    }
}

void f77_rewind(int unit) {
    FILE *f;
    fio_init_units();
    if (unit <= 0 || unit >= FIO_MAXUNIT || unit == 5 || unit == 6) {
        f77e_msg("f77: REWIND: unit %d cannot be rewound\n", unit);
        fio_exit(2);
    }
    if (fio_ufile[unit]) { fclose(fio_ufile[unit]); fio_ufile[unit] = 0; }   /* reopened by the next statement, at the start */
    if (f77s_rewind) f77s_rewind(unit);
    fio_uend[unit] = -1;
    fio_uaeof[unit] = 0;
}
