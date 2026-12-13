# FORT370 and FORTRAN H

Most programs that FORT370 will meet were written for IBM's FORTRAN
IV, for FORTRAN G or FORTRAN H, and most readers of this manual know
those compilers.  This chapter says where FORT370 and H part.  The
later chapters describe the language whole.

The short version: FORTRAN H compiles IBM's FORTRAN IV, a language of
the 1966 standard's era with IBM's own additions, and FORT370 compiles
FORTRAN 77.  FORT370 also accepts the parts of IBM's language that
programs for H use.  So a program that compiles under H should compile
under FORT370 and print the same thing, and when it does not, that is
a bug to report, unless this chapter lists it.

## What FORT370 implements

FORT370 implements the full language of ANSI X3.9-1978, not its
subset: CHARACTER data, block IF, `PARAMETER`, `IMPLICIT NONE`,
`OPEN`, `CLOSE` and `INQUIRE`, list-directed and internal I/O, the
generic intrinsic functions, and the rest.  NIST's FORTRAN 77 test
suite, FCVS 2.1, is its measure: its 192 programs compile on MVS 3.8j,
link with F77RT and run there, and 3346 of their 3348 tests pass.  The
two that fail are FM923's, and they fail for every compiler: a test
deleted from the suite left its cards in the program's data.

To the standard it adds all of MIL-STD-1753 and most of FORTRAN H's
own language, both described below.

## What FORT370 takes that FORTRAN H does not

What FORTRAN 77 added over FORTRAN IV is in FORT370, and H does not
have it.  Among it:

- `CHARACTER` variables, substrings, concatenation (`//`), and the
  character intrinsics `LEN`, `INDEX`, `CHAR`, `ICHAR` and the
  comparisons `LGE`, `LGT`, `LLE` and `LLT`.  Under H, text is
  Hollerith data held in numeric variables.
- The block `IF`: `IF (e) THEN`, `ELSE IF`, `ELSE` and `END IF`.
- `PARAMETER`, `IMPLICIT NONE`, `SAVE` and `INTRINSIC`.
- `OPEN`, `CLOSE` and `INQUIRE`; `READ (5,*)` and `PRINT *`, list
  directed; a `CHARACTER` variable as an internal file; `IOSTAT=`.
- The generic intrinsic functions: `ABS`, `SQRT`, `MAX` and the rest
  take an argument of any suitable type and give a result of its
  type.
- Expressions in an output list, a negative or computed `DO`
  parameter, and an array subscript of any integer expression.

FORTRAN H's `DO` loop also runs differently: see section 1.5.

From MIL-STD-1753, FORT370 takes `DO WHILE`, `END DO`, `INCLUDE`,
`IMPLICIT NONE`, the bit functions (`IAND`, `IOR`, `IEOR`, `NOT`,
`ISHFT`, `ISHFTC`, `IBITS`, `BTEST`, `IBSET`, `IBCLR` and the
subroutine `MVBITS`) and its octal and hexadecimal constants in
`DATA`.  And, as VAX FORTRAN and later Fortran 90 have them, a `DO`
with no label ended by `END DO`, names longer than six characters,
lower-case letters, and a comment after `!` on a line.

Here is a block `IF` and a `CHARACTER` variable, neither of which H
would take:

```{.fortran .compile .run}
      PROGRAM GREET
      CHARACTER*12 NAME
      NAME = 'MVS 3.8J'
      IF (LEN(NAME) .GT. 10) THEN
         WRITE (6,10) NAME(1:3), INDEX(NAME, '3.8')
      ELSE
         WRITE (6,10) 'NO', 0
      END IF
   10 FORMAT (' SYSTEM ', A, ', RELEASE AT COLUMN', I3)
      END
```

```{.output}
SYSTEM MVS, RELEASE AT COLUMN  5
```

## IBM's language that FORT370 takes

FORT370 takes the parts of FORTRAN IV beyond the 1966 standard that
programs for FORTRAN H use, and gives them H's meaning:

- Lengths in type statements, `IMPLICIT` and before `FUNCTION`:
  `INTEGER*2` (a halfword), `INTEGER*4`, `REAL*4`, `REAL*8`,
  `COMPLEX*8`, `COMPLEX*16`, `LOGICAL*1` (a byte) and `LOGICAL*4`, and
  a length after a name, `REAL A*8`.  Chapter 4 describes them.
- `COMPLEX*16`, written `DOUBLE COMPLEX` too, with H's functions
  `DCMPLX`, `DCONJG`, `CDABS`, `CDSQRT`, `CDEXP`, `CDLOG`, `CDSIN` and
  `CDCOS`, and later IBM's `DIMAG` and `DREAL`.
- Initial values in a type statement: `REAL X/1.0/, Y(3)/3*2.0/`.
- Hollerith constants, `5HHELLO`, in `DATA`, as actual arguments and
  in `FORMAT`; `A` editing of numeric items; and an array holding a
  format.
- Hexadecimal constants in `DATA`, `Z41100000`, right-justified in the
  item whatever its type, and the `Z` edit descriptor.
- `NAMELIST`, with H's records on output and H's or anyone's on input.
- `DEFINE FILE`, `FIND`, and `READ (a'n)` and `WRITE (a'n)` for
  direct access, as FORTRAN IV does it.
- `PUNCH`, which writes to unit 7.
- `CALL EXIT`, and IBM's names `ARSIN`, `ARCOS`, `DARSIN` and
  `DARCOS` for the arc sine and cosine.
- `RETURN i`, an alternate return, with the dummy arguments written
  `*` and the actual ones `*10`, as FORTRAN 77 has them.  H's `&10` in
  a `CALL` is refused: write `*10`.

## Where FORT370 does what FORTRAN H does

Where the 1978 standard leaves a matter to the processor, FORT370 does
what H does on MVS 3.8j, and the run time behaves as H's library,
FORTLIB, does:

- **Storage.**  Every variable of every program unit has its storage
  for the whole run, as under H: a subprogram's local variables keep
  their values from one call to the next, with or without `SAVE`.  A
  variable not given a value by `DATA` or an assignment holds whatever
  was there; it is not set to zero.
- **Linkage.**  A program unit is called with the OS linkage that H
  uses: register 1 points to the argument addresses, the last marked
  with X'80'; a function's value comes back in register 0 or floating
  register 0; a named `COMMON` block is a section of the same name,
  and blank `COMMON` is `#BLANK`.  Assembler routines written for H
  are called the same way.  Chapter 10 has the details, and the two
  places where FORT370's linkage differs.
- **Units.**  Unit `n` is the DD `FTnnF001`; unit 5 reads `SYSIN`
  and unit 6 writes `SYSPRINT` when their own DDs are missing.  The
  first character of each record printed is carriage control.
- **Errors at run time.**  An overflow, an underflow, a division by
  zero, or a function's argument out of its domain gets FORTLIB's own
  message (`IHC207I`, `IHC251I` and the rest), its traceback, and its
  standard fixup, five messages of each kind and the tenth ending the
  run; a program that had any ends with FORTLIB's summary of errors.
  Chapter 12 describes them.
- **Return codes.**  The compiler ends with IBM's codes: 0, 4 for
  warnings, 8 for errors, 12 and 16.  `STOP n` ends the program with
  `n` as the step's return code.
- **Arithmetic.**  The machine's own, the same as H's to the bit:
  `X**I` is repeated multiplication, and `SNGL`, `FLOAT` and `IFIX`
  give H's bits.  A constant expression the compiler works out gives
  the bits the running program would.
- **The listing.**  The compiler's listing looks like H's: the
  options, the source numbered by ISN, the messages, `XREF`, `MAP`
  and `LIST`.  The options are H's, in `PARM`, with H's defaults.

## Where FORT370 differs from FORTRAN H on purpose

**The `DO` loop.**  FORTRAN 77 counts a `DO` loop's trips before it
starts, and a loop whose count is zero or less is not run at all.
FORTRAN H runs the body of every loop at least once, and so do many
FORTRAN IV programs, on purpose or not.  FORT370 follows the standard
(11.10.3).  A program that counted on a one-trip loop needs its test
written out:

```{.fortran .compile .run}
      PROGRAM TRIPS
      N = 0
      K = 0
      DO 10 I = 1, N
         K = K + 1
   10 CONTINUE
      WRITE (6,20) K, I
   20 FORMAT (' TRIPS', I3, ', I =', I3)
      END
```

```{.output}
TRIPS  0, I =  1
```

Under H the loop is run once, and the same program prints
`TRIPS  1, I =  2`.

**Decimal constants and input.**  A decimal number in the source and
the same number read by `E`, `F`, `D`, `G` or list-directed input are
the same value, the nearest one of its type.  H truncates a REAL
constant instead, so a REAL here can be one unit above H's in its last
hexadecimal place (0.1 is X'4019999A' here, X'40199999' under H), and
so can whatever a program computes from it.

**Output.**  `E`, `F`, `D` and `G` editing print the value's own
digits, rounded at the last digit printed, to any width.  H's DOUBLE
PRECISION output can be a few units off in the sixteenth digit.

**The REAL functions.**  `SQRT`, `SIN`, `EXP` and the rest are
computed in long precision and cut to short: nearly always the exact
value truncated.  FORTLIB's short routines use their own
approximations, up to nine units off.  So a REAL result can differ
from H's in the last place, and a program that feeds such results back
into itself can carry the difference to its seventh digit.  The
DOUBLE PRECISION functions are within a unit of the exact value, and
usually closer than FORTLIB's.  Chapter 11 gives the measurements.

**A source without `END`.**  H stops with return code 16; FORT370
warns, return code 4, and compiles the unit as if `END` were there:

```{.fortran .warn expect="the source ends without an END statement"}
      PROGRAM NOEND
      WRITE (6,10)
   10 FORMAT (' DONE')
```

**Alternate returns.**  `RETURN i` sets register 0 to `i` and leaves
register 15 zero; H sets register 15 to `4*i`.  This matters only to
an assembler routine that calls a FORTRAN subroutine with alternate
returns, or is called as one.

**Names.**  A name may be longer than six characters.  An external
name, a program unit's or a `COMMON` block's, keeps its first eight,
since that is what MVS keeps: two subprograms in one source whose names
begin with the same eight characters are refused.

## What FORTRAN H has that FORT370 does not

- The debug facility: `DEBUG`, `AT`, `TRACE ON`, `TRACE OFF` and
  `DISPLAY`.  They are refused.
- FORTLIB's extended error handling, `ERRSET`, `ERRSAV`, `ERRSTR` and
  `ERRTRA`: the counts of messages cannot be changed.
- FORTLIB's service subroutines other than `EXIT`: `DUMP`, `PDUMP`,
  `DVCHK`, `OVERFL`, `SLITE` and `SLITET`.  A call to one compiles and
  is left unresolved by the linkage editor.
- FORTLIB's `GAMMA`, `ALGAMA`, `ERF`, `ERFC` and `COTAN`, and their
  DOUBLE PRECISION forms.
- `REAL*16` and `COMPLEX*32`, which H Extended has and H does not.
  FORT370 takes the words and gives the item a fullword, as it does
  any length it does not know.
- ISNs in the traceback after a run-time error (H's has none at
  `OPT=2` either).

The debug facility is refused as any statement FORT370 does not know
is:

```{.fortran .error expect="unrecognised statement"}
      PROGRAM DBG
      I = 1
      STOP
      DEBUG SUBCHK
      END
```
