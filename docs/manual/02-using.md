# Using FORT370

A FORTRAN program becomes a running one in four steps: FORT370
compiles its source to S/370 assembler, IFOX00 assembles it, the
linkage editor IEWL links the object with what it calls from F77RT,
and the load module runs.  On MVS the procedure F77CLG does all four.
On a host, `f77` does the first, and the assembler it writes is the
same, byte for byte, as FORT370's on MVS.  `docs/INSTALL-MVS.txt`
tells how to install FORT370, F77RT and F77CLG.

## Compiling on MVS

F77CLG compiles, assembles, links and runs one program, a member of a
source library named by `MEM=`:

    //RUN      EXEC F77CLG,MEM=HELLO
    //GO.SYSIN DD *
    ...the program's input on unit 5...
    /*

The compile step, `FORT`, runs `PGM=FORT370` in `REGION=8192K`.  Its
DDs are:

| DD | |
|---|---|
| `SYSIN` | the source: a data set or member, FB 80, or `DD *` |
| `SYSPUNCH` | the assembler written, FB 80 |
| `SYSPRINT` | the listing, `RECFM=FBA,LRECL=133` |
| `SYSTERM` | the messages, each with its line number |
| `SYSUT1` | a work data set: the source is copied to it |
| `SYSLIB` | a PDS, for `INCLUDE` (section 3.6); F77CLG has none |

The compiler reads the source twice, once to find its program units
and once to compile each, holding one unit at a time; `SYSUT1` is
where it keeps the source between.  Without it the whole source is
held in storage, which limits it to a few hundred kilobytes.  To use
`INCLUDE` with F77CLG, add the library after the `EXEC`:

    //FORT.SYSLIB DD DSN=your.INCLUDE.PDS,DISP=SHR

A source may hold any number of program units, a main program and
subprograms in any order, and FORT370 compiles them all into one
assembler source: one control section for each unit and one for each
`COMMON` block.

## Compiling on a host

The host compiler is `fort370` in a release's binaries and `out/f77`
when built from the source.  It takes a source file and writes an
assembler file:

    f77 [-p options] [-l listing] program.f program.asm

`-p` gives the options, as `PARM` does on MVS, and `-l` writes the
listing to a file.  Messages go to the standard error.  The assembler
goes to MVS as any card deck does, and IFOX00 assembles it there; the
release's host binaries are checked to write what FORT370 on MVS
writes, so a program may be compiled on either.  On a host, `INCLUDE`
reads a file beside the source or in the current directory.

## Messages and return codes

Each message names the line it is about, and shows the statement as
the compiler read it, its blanks taken out:

    f77: line 4: expected )
      in: Y=SQRT(X
    f77: line 5: statement label 30 is referred to but never defined
      in: END
    f77: compilation failed

On MVS these go to `SYSTERM`, and to the listing under the statement
they are about.  In a text read by `INCLUDE`, the line is the member's
own, and the member is named.

The step's return code is the worst severity reported, on IBM's
scale:

| Code | Meaning |
|---:|---|
| 0 | a clean compile |
| 4 | warnings only; the assembler is complete |
| 8 | errors; the assembler is incomplete, and should not be assembled |
| 12 | a program unit too large for one of the compiler's tables |
| 16 | no compile at all: no storage, or no source or output to be had |

F77CLG goes on after a 4 and stops after an 8, `COND=(4,LT,FORT)`, as
IBM's FORTHCLG does.  A warning is something the compiler took and
made sense of that is probably not what was meant.  A source that
ends without an `END` statement is one; an option H does not have is
another:

```{.fortran .warn opts="NOSOURCE,QUICK" expect="QUICK is not one of FORTRAN H's"}
      PROGRAM OPTS
      WRITE (6,10)
   10 FORMAT (' OPTIONS')
      END
```

## Options

The options are FORTRAN H's, given in `PARM` on MVS and after `-p` on
a host, separated by commas, and so are their defaults:

    NAME=MAIN,OPT=00,LINECNT=50,SIZE=0000K,SOURCE,EBCDIC,NOLIST,
    NODECK,LOAD,NOMAP,NOEDIT,NOID,NOXREF

With F77CLG they are `PARM.FORT`:

    //RUN      EXEC F77CLG,MEM=HELLO,PARM.FORT='XREF,MAP'

Of these, five change what FORT370 does:

`SOURCE`, `NOSOURCE`
:   Whether the listing shows the source.  The messages are shown
    either way.

`LINECNT=n`
:   The lines on a page of the listing.

`XREF`
:   A cross reference after each unit's source: each name, with the
    ISN of every statement it is in, and each label, with the
    statement that carries it and those that refer to it.

`MAP`
:   Each of the unit's names, with its type and its storage: local,
    dummy, static (`SAVE` or `DATA`), in `COMMON` at its offset, an
    external, a `PARAMETER`, and an array's bounds.

`LIST`
:   The assembler generated for each unit, in its part of the listing.
    Beside an operand that refers to a variable is the variable's
    name, as in H's `LIST`.

`NAME`, `OPT`, `SIZE`, `EBCDIC`, `DECK`, `LOAD`, `EDIT` and `ID` are
taken and shown, and do nothing.  FORT370 always optimizes: `OPT=0`
does not turn it off.  An option H does not have is a warning (return
code 4), and is ignored.

## The listing

The listing looks like H's.  Each program unit begins a page, with the
options in effect; then its source, each statement numbered as H
numbers it (ISN 2 is the first, and comments and continuation lines
have none); its messages, each with its statement's ISN and its
severity; the cross reference and map if asked for; and its
statistics.  The step ends with its own.  This, less its page heading,
is the listing of a three-line program with `XREF`:

```{.fortran .compile opts="XREF"}
      PROGRAM SQUARE
      DO 10 I = 1, 3
         WRITE (6,20) I, I*I
   10 CONTINUE
   20 FORMAT (1X, I2, I4)
      END
```

    COMPILER OPTIONS - NAME=  MAIN,OPT=00,LINECNT=50,SIZE=0000K,
                       SOURCE,EBCDIC,NOLIST,NODECK,LOAD,NOMAP,NOEDIT,NOID,XREF
    ISN 0002           PROGRAM SQUARE
    ISN 0003           DO 10 I = 1, 3
    ISN 0004              WRITE (6,20) I, I*I
    ISN 0005        10 CONTINUE
    ISN 0006        20 FORMAT (1X, I2, I4)
    ISN 0007           END
    ...
    SYMBOL  INTERNAL STATEMENT NUMBERS
    I       0003  0004
    LABEL   DEFINED   REFERENCES
         10    0005      0003
         20    0006      0004
    ...
    *STATISTICS*     SOURCE STATEMENTS =       6
    *STATISTICS*  NO  DIAGNOSTICS GENERATED

## Assembling and linking

FORT370's assembler is IFOX00's, and needs `PARM='OBJ,NODECK'`:
without `OBJ`, IFOX00 assembles it cleanly and writes nothing.  Its
`SYSLIB` is `SYS1.MACLIB`.  F77CLG's assembly listing is `DUMMY`,
since what FORT370 writes assembles cleanly; an assembly that ends with
return code 8 is a compiler bug, worth reporting, and
`//ASM.SYSPRINT DD SYSOUT=*` shows where.

F77RT is the link's `SYSLIB`.  The linkage editor's automatic call
takes from it what the program calls, of FORT370's run time and of
libc370 beneath it, and nothing else.  A main program's object carries
its entry point, so the link needs no `ENTRY` statement and no
`INCLUDE`:

    //LKED     EXEC PGM=IEWL,PARM='MAP,LET,LIST',REGION=2048K
    //SYSLIN   DD DSN=&&OBJ,DISP=(OLD,DELETE)
    //SYSLIB   DD DSN=your.FORT370.F77RT,DISP=SHR
    //SYSLMOD  DD DSN=&&LOAD(GO),DISP=(NEW,PASS),UNIT=SYSDA,
    //            SPACE=(TRK,(30,10,5))
    //SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(5,5))
    //SYSPRINT DD SYSOUT=*

The loader, `PGM=LOADER`, runs a program without a load module, given
`SIZE` for the program and the run time together and a `REGION` 230K
above it: `PARM='SIZE=1024K',REGION=4096K` and the same `SYSLIN` and
`SYSLIB`.

Subprograms compiled separately are linked as any objects are: put
their objects in `SYSLIN` beside the main program's, or in a library
on `SYSLIB` ahead of F77RT.

## Running

A unit `n`, 0 to 99, is the DD `FTnnF001`.  Units 5, 6 and 0 fall back
to `SYSIN`, `SYSPRINT` and `SYSTERM` when their own DDs are missing.
F77CLG's `GO` step has `FT06F001` and `FT05F001`, the latter
`DDNAME=SYSIN`, so a program's input is `//GO.SYSIN DD *`; without
one, unit 5 is at its end at once.  Any other unit a program uses
needs its DD; chapter 8 says what each kind of file needs.

```{.fortran .compile .run}
      PROGRAM ADD
      READ (5,*) I, J
      WRITE (6,10) I, J, I+J
   10 FORMAT (' ', I4, ' +', I4, ' =', I5)
      END
```

```{.input}
   17   25
```

```{.output}
  17 +  25 =   42
```

A program's arrays and `COMMON` are static storage in its load module,
beside the part of the run time it uses, and the run time takes about
70K more when it starts.  A program with no arrays that prints runs in
about 210K.  F77CLG's `GO` step asks for `REGION=4096K`; a program
with large arrays needs more, up to what the system grants.  When the
region is too small, the program ends at once with return code 12 and
no output.

`STOP n` ends the program with `n` as the step's return code (a
`STOP` with a character string, or none, gives 0); so does `CALL
EXIT`, with 0.  An error at run time that ends the program
(chapter 12) gives 16.
