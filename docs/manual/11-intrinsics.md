# Intrinsic functions

## Generic and specific names

FORT370 has FORTRAN 77's intrinsic functions (FORTRAN 77 15.10), IBM's
for `COMPLEX*16`, and MIL-STD-1753's bit functions.  Most have a
**generic** name, which takes an argument of any suitable type and
gives a result of its type, and **specific** names, one per type, which
are FORTRAN IV's: `SQRT(X)` is `DSQRT(X)` when `X` is `DOUBLE
PRECISION` and `CSQRT(X)` when it is `COMPLEX`.  A specific name may be
passed as an actual argument, if named in `INTRINSIC`; a generic name
may not, and neither may the type conversions, `MAX`, `MIN` and their
kin, or the character comparisons (FORTRAN 77 15.9.3).

An intrinsic's name may be given to a variable or a program's own
subprogram instead; the intrinsic is then not available in that unit
(section 5.7).  Under FORTRAN 77, typing an intrinsic's name in a type
statement does not change the intrinsic.

In the tables, `I` is an `INTEGER` argument, `R` a `REAL`, `D` a
`DOUBLE PRECISION`, `C` a `COMPLEX`, `Z` a `COMPLEX*16`, and `S` a
`CHARACTER`.

## Type conversion

| Generic | Specific | Value |
|---|---|---|
| `INT` | `INT(R)`, `IFIX(R)`, `IDINT(D)` | an integer, truncated toward zero |
| `REAL` | `REAL(I)`, `FLOAT(I)`, `SNGL(D)` | a REAL; `SNGL` drops the low half |
| `DBLE` | `DBLE(R)`, `DFLOAT(I)` | a DOUBLE PRECISION |
| `CMPLX` | `CMPLX(R)`, `CMPLX(R1, R2)` | a COMPLEX |
| | `DCMPLX(D1, D2)` | a COMPLEX*16 |
| | `ICHAR(S)`, `CHAR(I)` | a character's code, and the character of a code |
| `AINT` | `AINT(R)`, `DINT(D)` | truncated to a whole number |
| `ANINT` | `ANINT(R)`, `DNINT(D)` | the nearest whole number, a half away from zero |
| `NINT` | `NINT(R)`, `IDNINT(D)` | the nearest integer, a half away from zero |

`REAL` and `DBLE` of a `COMPLEX` argument take its real part; `DREAL`
does so for `COMPLEX*16`.  `ICHAR` and `CHAR` use EBCDIC's codes, 0 to
255: `ICHAR('A')` is 193.

## Arithmetic

| Generic | Specific | Value |
|---|---|---|
| `ABS` | `IABS`, `ABS`, `DABS`, `CABS(C)`, `CDABS(Z)` | the absolute value; a complex one's modulus |
| `MOD` | `MOD`, `AMOD`, `DMOD` | `a1 - INT(a1/a2)*a2`, the sign of `a1` |
| `SIGN` | `ISIGN`, `SIGN`, `DSIGN` | `|a1|` with the sign of `a2` |
| `DIM` | `IDIM`, `DIM`, `DDIM` | `a1 - a2` if positive, else 0 |
| | `DPROD(R1, R2)` | the DOUBLE PRECISION product of two REALs |
| `MAX` | `MAX0`, `AMAX1`, `DMAX1`; `AMAX0`, `MAX1` | the largest of two or more |
| `MIN` | `MIN0`, `AMIN1`, `DMIN1`; `AMIN0`, `MIN1` | the smallest of two or more |

`AMAX0` and `AMIN0` take integers and give a REAL; `MAX1` and `MIN1`
take REALs and give an integer.  `MOD`, `AMOD` and `DMOD` are the
textbook `a1-INT(a1/a2)*a2`, as in FORTLIB: when `a1/a2` is past an
integer's range the result means nothing.

## Mathematical functions

| Generic | REAL | DOUBLE | COMPLEX | COMPLEX*16 |
|---|---|---|---|---|
| `SQRT` | `SQRT` | `DSQRT` | `CSQRT` | `CDSQRT` |
| `EXP` | `EXP` | `DEXP` | `CEXP` | `CDEXP` |
| `LOG` | `ALOG` | `DLOG` | `CLOG` | `CDLOG` |
| `LOG10` | `ALOG10` | `DLOG10` | | |
| `SIN` | `SIN` | `DSIN` | `CSIN` | `CDSIN` |
| `COS` | `COS` | `DCOS` | `CCOS` | `CDCOS` |
| `TAN` | `TAN` | `DTAN` | | |
| `ASIN` | `ASIN` | `DASIN` | | |
| `ACOS` | `ACOS` | `DACOS` | | |
| `ATAN` | `ATAN` | `DATAN` | | |
| `ATAN2` | `ATAN2` | `DATAN2` | | |
| `SINH` | `SINH` | `DSINH` | | |
| `COSH` | `COSH` | `DCOSH` | | |
| `TANH` | `TANH` | `DTANH` | | |

The angles are in radians.  IBM's names `ARSIN`, `ARCOS`, `DARSIN`
and `DARCOS` are `ASIN`, `ACOS`, `DASIN` and `DACOS`.  `ATAN2(Y, X)`
is the angle of the point `(X, Y)`, from -pi to pi.  An argument
outside a function's domain, `SQRT(-4.0)` or `ALOG(0.0)`, gets
FORTLIB's message and its standard fixup (chapter 12).

## Complex functions

| Generic | Specific | Value |
|---|---|---|
| `AIMAG` | `AIMAG(C)`, `DIMAG(Z)` | the imaginary part |
| `CONJG` | `CONJG(C)`, `DCONJG(Z)` | the conjugate |

and `ABS`, `SQRT`, `EXP`, `LOG`, `SIN` and `COS` above.  The generic
names take `COMPLEX*16` arguments, as gfortran's do.

## Character functions

| Function | Value |
|---|---|
| `LEN(S)` | the length of `S` |
| `INDEX(S1, S2)` | where `S2` first begins in `S1`, or 0 |
| `LGE(S1, S2)`, `LGT`, `LLE`, `LLT` | `S1 .GE. S2` and the rest, in ASCII's order |

`LLT` and its kin compare as if the characters were ASCII, the shorter
padded with blanks, so that a program sorts the same way on any
machine (FORTRAN 77 15.10); `.LT.` and the other operators compare in
EBCDIC's order.

## Bit functions

MIL-STD-1753's bit functions work on `INTEGER` values, bit 0 the
rightmost, and are compiled in line:

| Function | Value |
|---|---|
| `IAND(I1, I2)`, `IOR`, `IEOR` | bitwise and, or, exclusive or |
| `NOT(I)` | bitwise complement |
| `ISHFT(I, N)` | `I` shifted left `N` bits, or right `-N`, zeros in |
| `ISHFTC(I, N, K)` | the rightmost `K` bits of `I` rotated `N` places |
| `IBITS(I, P, L)` | the `L` bits of `I` from bit `P`, right-justified |
| `BTEST(I, P)` | `.TRUE.` if bit `P` of `I` is 1 |
| `IBSET(I, P)`, `IBCLR(I, P)` | `I` with bit `P` set to 1, or 0 |

`CALL MVBITS(I1, P1, L, I2, P2)` copies the `L` bits of `I1` from bit
`P1` into `I2` from bit `P2`, leaving its other bits.

```{.fortran .compile .run}
      PROGRAM INTRIN
      WRITE (6,10) NINT(2.5), NINT(-2.5), MOD(-7, 3), ISHFT(1, 4),
     &             IBITS(255, 4, 2), ICHAR('A')
      WRITE (6,20) 'A' .LT. '1', LLT('A', '1'), BTEST(8, 3)
   10 FORMAT (' ', 6I5)
   20 FORMAT (' ', 3L3)
      END
```

```{.output}
    3   -3   -1   16    3  193
  T  F  T
```

## Accuracy

The functions are FORT370's own, in its run time, and are measured
against the exact values (2026-10-15 to 10-26, on TK5).  A unit is one
in the last hexadecimal place of the result.

- **REAL** functions are computed in long precision and cut to short:
  nearly always the exact value truncated, at any argument.  FORTLIB's
  short routines, which FORTRAN H's programs call, round `SQRT` and
  `EXP` and use their own approximations for the others, up to nine
  units off (`SIN`, `ATAN2`).  The two agree bit for bit for some
  arguments only, and a program whose REAL results feed back into it
  can part from H's output in the seventh significant digit.
- **DOUBLE PRECISION**: `DSQRT` is correctly rounded, as FORTLIB's is.
  `DEXP`, `DLOG`, `DLOG10`, `DATAN`, `DATAN2`, `DASIN`, `DACOS`,
  `DSINH`, `DCOSH`, `DTANH`, `DTAN` and `D**D` are within 0.7 of a
  unit, and correctly rounded for all but about one argument in a
  hundred; FORTLIB's are within 1 to 27, and `DTAN` far worse near its
  poles.  `DSIN` and `DCOS` are within half a unit at every argument
  tested; FORTLIB's are off by tens of thousands for `|x| < 50`.
- **COMPLEX** functions are within a unit of the result's magnitude,
  where FORTLIB's are within 14; complex division is done in double
  precision.  **COMPLEX*16** functions are within 0.5 to 1.9 units.
- `SIN`, `COS` and `TAN` reduce an argument exactly, by the bits of
  2/pi, up to FORTLIB's own limits.

The DOUBLE PRECISION functions take 2 to 13 times FORTLIB's time,
which is hand-written for fourteen digits and no more.
