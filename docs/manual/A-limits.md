# Appendix A: Limits {-}

FORT370 compiles one program unit at a time, and its tables hold one
unit.  On MVS they are sized to fit the compiler's region,
`REGION=8192K`; the host compiler's are four times as large.  A unit
too large for a table ends the compile with return code 12 and a
message naming the table.  The limits below are the MVS compiler's,
with the host's where they differ.

## The source {-}

| | |
|---|---|
| A statement, all its lines | 8192 characters |
| Continuation lines | as many as fit |
| A name | 31 characters significant |
| An external name | 8 characters |
| Program units in one source | 256 (host 1024) |
| `INCLUDE` | nested, but not into a text being read |

## A program unit {-}

| | MVS | Host |
|---|---:|---:|
| Names (variables, arrays, functions, constants) | 4096 | 16384 |
| Statement labels | 4096 | 16384 |
| Arrays | 1024 | 4096 |
| Dimensions of an array | 7 | 7 |
| `COMMON` blocks | 64 | 64 |
| `COMMON` members, all blocks together | 256 | 256 |
| `EQUIVALENCE` pairs | 256 | 256 |
| `FORMAT` statements | 256 | 256 |
| Statement functions | 64 | 64 |
| A statement function's dummy arguments | 16 | 16 |
| `NAMELIST` groups | 64 | 64 |
| `DEFINE FILE` units | 64 | 64 |
| `DATA` values | 8192 | 8192 |
| Nesting of `DO` loops and `IF` blocks | 64 | 64 |
| Nesting of parentheses in an expression | 90 | 90 |

What fills first in a large unit is the compiler's intermediate code:
8192 instructions and 1024 basic blocks a unit on MVS, 32768 and 4096
on a host.  A scalar assignment is about three instructions and an
array assignment with constant subscripts about nine; a logical `IF`
is two blocks and a labelled statement one.  Measured with units of
one shape each (`bench/limits.py`), the largest that compile are:

| A unit of | MVS | Host | FORTRAN H, `OPT=2` |
|---|---:|---:|---:|
| array assignments, straight-line | 903 | 3633 | 8000 or more |
| logical `IF` statements | 508 | 2044 | 450 |
| labelled statements | 1017 | 4089 | 900 |
| scalar assignments, a new variable each | 2703 | 10895 | 16000 or more |
| `CALL`s of 60 arguments | 136 | 546 | |

Every unit of NIST's FCVS and of the programs FORT370 has been tested
with fits, the largest in `REGION=6144K`.  A unit too large is best
split into subprograms, which is what H's limits asked of programs
too.

## A running program {-}

| | |
|---|---|
| Units | 0 to 99 |
| A formatted record | 1024 characters |
| A format held in a variable | 1024 characters |
| Nested groups in a format | 16 |
| An unformatted record | 65536 bytes |
| Storage: arrays, `COMMON` and code | the region, less the run time's |

A program's storage is static, in its load module, and all of it must
fit the step's region with the run time and its stack: about 210K for
a program with no arrays, and the largest region TK5 grants is 8704K.
