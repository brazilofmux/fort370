# Preface {-}

FORT370 is a FORTRAN 77 compiler for MVS 3.8j.  It runs on MVS itself,
as the load module FORT370 in the procedure F77CLG, and on Linux, macOS
and Windows as `f77`, the host compiler.  The two are the same program
and write the same assembler, byte for byte.  The assembler goes to the
system's own IFOX00, and the system's linkage editor makes the load
module, taking what the program calls from F77RT, FORT370's run-time
library.  IBM's FORTLIB is never used.

This manual describes the language FORT370 accepts and what its
programs do.  It is written for someone who already knows FORTRAN,
most likely IBM's FORTRAN IV as FORTRAN G and FORTRAN H compile it,
the compilers that came with OS/360 and that TK4- and TK5 still carry.
It is not a tutorial.

**This manual is a draft.**  The compiler is complete for what it sets
out to do (section 1.1), and the manual is new: its chapters are being
written one at a time.  Where the manual and the compiler disagree,
report it, and say which one you think is wrong.

## Three languages {-}

Three definitions of FORTRAN matter here, and this manual names them
throughout:

FORTRAN 77
:   ANSI X3.9-1978, *American National Standard Programming Language
    FORTRAN*: the language FORT370 implements, the full language and
    not the subset.  On a matter of meaning, the 1978 text decides
    wherever it speaks.  Its full text is public as the federal
    adoption FIPS PUB 69-1.

FORTRAN H
:   IBM's FORTRAN IV as installed on MVS 3.8j (*IBM System/360 and
    System/370 FORTRAN IV Language*, GC28-6515; *FORTRAN IV (G and H)
    Programmer's Guide*, GC28-6817).  It is the FORTRAN of most
    programs written for this system, and H is the optimizing compiler
    whose output FORT370's is measured against.  FORT370 also accepts
    IBM's additions that such programs use, and wherever the 1978 text
    is silent, FORT370 does what FORTRAN H does on the same system,
    measured there.

MIL-STD-1753
:   *Military Standard FORTRAN, DOD Supplement to American National
    Standard X3.9-1978* (1978): a short list of additions that nearly
    every FORTRAN 77 compiler of its day took, `DO WHILE`, `END DO`,
    `INCLUDE`, `IMPLICIT NONE` and the bit functions among them.
    FORT370 takes all of it.

The rule that joins them is: **1978 where 1978 speaks, then FORTRAN
H.**  FORT370 takes IBM's language beyond the standard where a program
written for IBM needs it, but never in a way that changes what a
standard-conforming program means.

## How this manual is checked {-}

Every example marked as a program in this manual is compiled by the
host compiler each time FORT370's tests run (`make test`, through
`bench/manual.py check`), and held to the return code the text gives
it.  An example said to be refused is checked to be refused, with the
message quoted.  An example said to compile is checked to compile
without a message of any kind.  An example shown with its output was
run on MVS 3.8j, and its output is what the program printed there
(`bench/manual.py run`).

## Citations {-}

The standard is cited by its own section numbers, as FIPS PUB 69-1
prints them: 11.10 is section 10 of chapter 11, the DO statement.
IBM's manuals are cited by order number.  Neither is quoted at length
here; read them for the full text.
