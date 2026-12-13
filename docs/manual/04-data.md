# Data types and constants

## The types

FORT370 has FORTRAN 77's six types, with the lengths IBM's FORTRAN IV
gives them, and storage as FORTRAN H lays it out:

| Type | Also written | Bytes | Holds |
|---|---|---:|---|
| `INTEGER` | `INTEGER*4` | 4 | a fullword, -2147483648 to 2147483647 |
| `INTEGER*2` | | 2 | a halfword, -32768 to 32767 |
| `REAL` | `REAL*4` | 4 | short floating point: 6 to 7 decimal digits |
| `DOUBLE PRECISION` | `REAL*8` | 8 | long floating point: 15 to 16 decimal digits |
| `COMPLEX` | `COMPLEX*8` | 8 | two REALs, the real part first |
| `COMPLEX*16` | `DOUBLE COMPLEX` | 16 | two DOUBLE PRECISIONs |
| `LOGICAL` | `LOGICAL*4` | 4 | `.TRUE.`, held as 1, or `.FALSE.`, 0 |
| `LOGICAL*1` | | 1 | the same in a byte |
| `CHARACTER*n` | | n | n characters of EBCDIC |

A length may follow the type, `REAL*8 A, B`, or a name, `REAL A*8, B`,
the second overriding the first for its name.  `IMPLICIT`, `FUNCTION`
and `CHARACTER` take lengths the same way.  A length FORT370 does not
know for a type, `INTEGER*8`, `REAL*16` or `COMPLEX*32` among them, is
taken without a word and gives the item a fullword of its type (an
`INTEGER*8` is an `INTEGER`, a `REAL*16` a `REAL`).  FORTRAN H does not
have them either.

A name not given a type by a type statement has the type its first
letter gives it: `I` to `N` `INTEGER`, the rest `REAL`, unless
`IMPLICIT` says otherwise (section 5.2).

## Integers

An `INTEGER` is a fullword, in two's complement.  Arithmetic on it
that goes past its range wraps, as the machine's does, without a
message: 2147483647 + 1 is -2147483648.  Division truncates toward
zero, and `MOD` takes the sign of its first argument.

An `INTEGER*2` is a halfword, as in H.  In arrays, `COMMON`,
`EQUIVALENCE`, `DATA` and unformatted records it takes two bytes, and
`COMMON` is not padded after it.  In an expression it is a fullword,
as H computes it.  A value stored in one, by assignment or by `READ`,
keeps its low sixteen bits, sign extended: 40000 is -25536.

## Floating point

`REAL` and `DOUBLE PRECISION` are System/370's hexadecimal floating
point, short and long: a sign, an exponent of 16 from -64 to 63, and
a fraction of six hexadecimal digits or fourteen.  Their magnitudes
run from about 5.4E-79 to 7.2E75, both of them.  The fraction is
normalized to a nonzero leading hexadecimal digit, so the precision of
a REAL is 21 to 24 bits, as the value falls in its power of 16, and of
a DOUBLE PRECISION 53 to 56.

A REAL's arithmetic is the machine's short instructions, a DOUBLE
PRECISION's the long ones, which truncate as System/370's do; the
results are FORTRAN H's to the bit.  An overflow, an underflow or a
division by zero while the program runs is reported as FORTLIB
reports it (chapter 12).

## Complex

A `COMPLEX` is two REALs, the real part and then the imaginary, and a
`COMPLEX*16` two DOUBLE PRECISIONs.  `COMPLEX` with `DOUBLE PRECISION`
in an expression gives `COMPLEX*16`, as in H.  Chapter 11 lists the
functions that take them.

## Logical

A `LOGICAL` is a fullword, 1 for `.TRUE.` and 0 for `.FALSE.`, and a
`LOGICAL*1` a byte holding the same, as in H: in arrays, `COMMON`,
`EQUIVALENCE` and records it takes one byte.  In an expression it is a
fullword.

## Character

A `CHARACTER*n` item is `n` characters, `n` at least 1; `CHARACTER`
alone is `CHARACTER*1`.  The length is an integer constant, a
`PARAMETER`, a constant expression in parentheses, or `(*)` for a dummy
argument, a `PARAMETER` constant, or a function that takes its length
from its caller:

```{.fortran}
      CHARACTER*8 NAME, LINE*132
      CHARACTER*(2*N+1) FIELD          ! N a PARAMETER
      CHARACTER*(*) TEXT               ! a dummy argument
```

The characters are EBCDIC, and comparisons of character values with
`.LT.` and the rest are in EBCDIC's order, in which lower case comes
before upper case and both before the digits.  `LLT`, `LLE`, `LGT`
and `LGE` compare in ASCII's order instead, as FORTRAN 77 has them, so
a program that sorts by them sorts as it would on any machine.
Chapter 6 has the details.

## Constants

An **integer constant** is digits: `0`, `42`, `2147483647`.  A larger
one is refused, except that `2147483648` is taken so that
`-2147483648` may be written.

A **real constant** has a decimal point, an exponent, or both: `1.0`,
`1.`, `.5`, `2E10`, `1.5E-3`.  A **double precision constant** has a
`D` exponent: `1D0`, `3.14159265358979D0`.  A decimal constant is the
nearest value of its type to the decimal number, rounded once.  (H
truncates a REAL constant, so 0.1 is X'4019999A' here and X'40199999'
under H.)  A constant past the largest value of its type is the
largest value, and one below the smallest is zero.

A **complex constant** is two integer or real constants in
parentheses, `(1.0, -2.5)`.  If either is double precision, it is a
`COMPLEX*16` constant: `(1.0D0, 0.0)`.

A **logical constant** is `.TRUE.` or `.FALSE.`

A **character constant** is characters between apostrophes, an
apostrophe within it written twice: `'IT''S'` is the four characters
`IT'S`.  Its length is the number of characters, at least one.

A **Hollerith constant** is `nH` and the `n` characters after it,
blanks and all: `5HHELLO`.  FORTRAN IV's way of writing text, it may
be used in `DATA`, as an actual argument, and in a `FORMAT`; in `DATA`
it fills its item from the left, padded with blanks, as `A` editing
would.

A **hexadecimal constant** is FORTRAN H's `Z` and up to twice as many
hexadecimal digits as the item has bytes, `Z41100000`, or
MIL-STD-1753's `Z'41100000'`; an **octal constant** is
MIL-STD-1753's `O'17'`.  They may be used only in `DATA`, where they
give an item of any type its bits: right-justified, zeros on the left,
and the leftmost digits of a constant too long for the item lost, as
in H.  `DATA X /Z41100000/` makes `X` 1.0.  Among a `DATA`
statement's values `ZFF` is that constant, unless a `PARAMETER` has the
name.

A **named constant** is given by `PARAMETER` (section 5.6), and may be
used wherever a constant of its type may, except as part of a complex
constant.

This program shows a halfword's wrap, a REAL's bits and a
DOUBLE PRECISION's, and a COMPLEX*16 made from a constant with a
`D` part:

```{.fortran .compile .run}
      PROGRAM KINDS
      INTEGER*2 H
      REAL R
      DOUBLE PRECISION D
      DOUBLE COMPLEX Z
      CHARACTER*4 C
      H = 40000
      R = 0.1
      D = 0.1D0
      Z = (1.0D0, 2.0) / 3.0
      C = 'IT''S'
      WRITE (6,10) H, R, D
      WRITE (6,20) Z, C
   10 FORMAT (' ', I7, 1X, Z8, 1X, Z16)
   20 FORMAT (' ', 2F10.6, 1X, A)
      END
```

```{.output}
 -25536 4019999A 401999999999999A
  0.333333  0.666667 IT'S
```
