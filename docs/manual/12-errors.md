# Errors at run time

FORT370's run time reports the errors of a running program as FORTRAN
H's library, FORTLIB, reports them: the same messages, with the same
numbers, the same tracebacks, the same standard fixups, and the same
limits on how many are printed.  A program that has run under H and
met an error meets it here in the same words.

## Interrupts

Three program interrupts are taken and the program goes on:

| Message | Error | Fixup |
|---|---|---|
| `IHC207I` | exponent overflow, `1.0E70*1.0E70` | the largest number of the result's sign |
| `IHC208I` | exponent underflow, `1.0E-70*1.0E-70` | zero |
| `IHC209I` | a division by zero, fixed or floating | the dividend: `1/0` is 1 |

Integer overflow is not reported: an `INTEGER` result past
its range wraps without a message, under H and here alike.  An
underflow inside the run time's own functions, `EXP(-200.0)` among
them, gives zero without a word, where FORTLIB's `EXP` reports its own
`IHC208I`.  A division whose quotient is never used is not compiled at
all, and so cannot be an error, where H compiles it and reports it.

## Functions out of their domains

A mathematical function given an argument outside its domain, or one
whose result would overflow, gets FORTLIB's message for that
function, and FORTLIB's standard fixup as its value.  Among them:

| Call | Message | Value |
|---|---|---|
| `SQRT(-4.0)` | `IHC251I` | 2.0, the root of the magnitude |
| `ALOG(0.0)` | `IHC253I` | the largest negative number |
| `ALOG(-1.0)` | `IHC253I` | 0.0, the log of the magnitude |
| `ARSIN(1.5)` | `IHC257I` | 0.0 |
| `SIN(1.0E10)` | `IHC254I` | 0.7071068 |
| `EXP(200.0)` | `IHC252I` | the largest number |
| `(-2.0)**0.5` | `IHC253I` | 1.4142135 |
| `0**0`, `0.0**0.0` | `IHC241I`, `IHC244I` | 0 |
| `CEXP((200.0,1.0))` | `IHC271I` | the largest number times (COS 1, SIN 1) |
| `CLOG((0.0,0.0))` | `IHC273I` | the largest negative number |

The DOUBLE PRECISION functions have their own numbers, ten above the
REAL ones (`DSQRT(-4D0)` is `IHC261I`), and the `COMPLEX*16` ones
`IHC281I` to `IHC285I`.  The limits are FORTLIB's as it tests them,
which are a little off the ones its messages print: `EXP`'s 174.673 is
174.6730957, where the result would overflow.

## What is printed

Each message goes to unit 6 among the program's own records.  After
the message comes a traceback, the routines from the one in error back
to the main program, each with the registers it was called with, and
then `STANDARD FIXUP TAKEN` and the program goes on.  The first five
errors of each number are printed in full; later ones are counted.
The tenth error of a number ends the program, after `IHC900I`, with
return code 16.  A program that had any errors ends with FORTLIB's
`SUMMARY OF ERRORS`, the count of each, on a page of its own.  A
program that takes `SQRT(-4.0)` and prints the result with `F8.3`
prints this on TK5 (cut here after register 15, to fit the page;
registers 0 and 1 follow on each line):

```
IHC251I SQRT NEGATIVE ARGUMENT=-0.4000000E 01

TRACEBACK  ROUTINE  CALLED FROM ISN   REG.  14   REG.  15

           SQRT                       520A5930   000B98B8

              F77MAIN                 420BEAF0   000A58E0

ENTRY POINT=  000A58E0

STANDARD FIXUP TAKEN , EXECUTION CONTINUING
Y =   2.000
```

and on a new page:

```
SUMMARY OF ERRORS FOR THIS JOB   ERROR NUMBER   NUMBER OF ERRORS

                                  251              1
```

Where FORT370's traceback differs from FORTLIB's: it has no ISNs
(H's has none at `OPT=2` either); it names the main program `F77MAIN`;
and a subprogram FORT370 put in line in its caller is not a routine of
its own in it.

FORTLIB's `ERRSET`, which changes the counts, is not there.

## Input and output errors

An error in a `READ` or `WRITE` with `ERR=` or `IOSTAT=`, and an end
of file with `END=` or `IOSTAT=`, go where the statement says (section
8.2).  Without them, the program ends, with a message on unit 6
among the program's own records.

An end of file is reported as FORTLIB reports it, with the unit, a
traceback and the summary, and return code 16:

    IHC217I FIOCS - END OF DATA SET ON UNIT    5

An error is reported in FORT370's own words, with return code 2:

    f77: cannot OPEN unit 6

A character that is no digit in a numeric field read by a format is
reported as FORTLIB reports it, counted, and counts as a zero: `12X45`
read by `I5` is 12045.

    IHC215I CONVERT - ILLEGAL   DECIMAL   CHARACTER X

The tenth in a program ends it, as on FORTRAN H.  A list-directed `READ`
does not report one: `12X45` is 12 to an `INTEGER`, which takes the
number as far as it goes, and zero to a `REAL`.  Give a `READ` of doubtful data `ERR=` or `IOSTAT=`.

`DEFINE FILE`'s direct access reports as FORTLIB does: a record
longer than its length is cut with `IHC212I`; a record number out of
range (`IHC232I`), or a `READ` before the data set has been written
(`IHC236I`), skips the statement.

A format that is wrong when the statement uses it ends the program
with a message naming it, unless the statement has `ERR=` or `IOSTAT=`.

## Storage

A program whose region is too small for it, its arrays, and the run
time's stack ends at once with return code 12 and nothing printed.
Raise the `GO` step's `REGION`.

An abend in the program itself, a subscript far outside its array
that addresses storage the program does not have, or a call to a
subprogram the link did not find, ends it as any MVS program ends;
give the step a `SYSUDUMP` DD to see where.
