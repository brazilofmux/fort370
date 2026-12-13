# Specification statements

The specification statements give names their types, shapes, storage
and initial values.  They come after a program unit's header and
before its first executable statement (section 3.5), and they compile
to no instructions.

## Type statements

A type statement names the type of the names in its list, and may give
each its dimensions, its length and an initial value:

```{.fortran}
      INTEGER I, J, K(10)
      REAL*8 X, Y(3,3)
      DOUBLE PRECISION D
      COMPLEX Z, W*16
      LOGICAL*1 FLAGS(80)
      CHARACTER*8 NAME, LINES(60)*132
```

FORTRAN IV's initial values, a value list between slashes after a
name, are taken too, as a `DATA` statement would give them:

```{.fortran}
      REAL X/1.0/, Y(3)/3*2.0/
      INTEGER*4 N/100/
```

A type statement may name a function, to give its result that type
(section 10.2).

## IMPLICIT

`IMPLICIT` changes the type that a name's first letter gives it, for a
letter or a range of them:

```{.fortran}
      IMPLICIT DOUBLE PRECISION (A-H, O-Z)
      IMPLICIT INTEGER*2 (I-K), CHARACTER*8 (C), LOGICAL (L)
```

`IMPLICIT NONE`, from MIL-STD-1753, gives no letter a type, so that
every name must be given one by a type statement; a name used without
one is an error:

```{.fortran .error expect="X is not declared (IMPLICIT NONE)"}
      PROGRAM STRICT
      IMPLICIT NONE
      INTEGER I
      I = 1
      X = 2.0
      END
```

`IMPLICIT` statements come before every other specification but
`PARAMETER`.  A name beginning with `$` is `REAL`, whatever
`IMPLICIT` says.

## Arrays and DIMENSION

An array has up to seven dimensions, each given as a lower and an
upper bound, `L:U`, or as an upper bound alone, the lower then being
1.  The bounds may be negative, and an array has `U-L+1` elements in
each dimension.  The dimensions are given in a type statement, in
`DIMENSION`, or in `COMMON`:

```{.fortran}
      DIMENSION A(100), GRID(-5:5, 0:10)
      REAL B(3,3,3)
      COMMON /TABLE/ T(1000)
```

An array is held in column order, as FORTRAN has always held it: the
first subscript varies fastest.  `A(I,J)` of an `A(M,N)` is element
`I + M*(J-1)` from the start.

In a subprogram, a dummy argument's bounds may be integer expressions
of the subprogram's other dummy arguments and its `COMMON`: an
**adjustable array**, its shape fixed at each call.  The last upper
bound may be `*`, an **assumed-size array**, which takes whatever
size the actual argument has:

```{.fortran .compile}
      SUBROUTINE SCALE(A, LDA, N, S)
      INTEGER LDA, N
      REAL A(LDA, *), S
      DO 20 J = 1, N
         DO 10 I = 1, N
            A(I,J) = A(I,J) * S
   10    CONTINUE
   20 CONTINUE
      END
```

FORTRAN IV's own way of writing an assumed-size array, a last bound
of 1, works as it does under H: subscripts past it reach the actual
argument's later elements.  A subscript outside an array's bounds is
not checked when the program runs.

## COMMON

`COMMON` puts variables and arrays in a block of storage that every
program unit naming the block shares.  A block has a name between
slashes, or none, which is blank `COMMON`:

```{.fortran}
      COMMON /COEF/ A, B, C(10)
      COMMON X, Y               ! blank COMMON
      COMMON /COEF/ D           ! continues /COEF/ after C
```

Each unit may lay out a block differently: what the block holds is its
bytes, and a unit's names for them are its own.  On MVS a named block
is a control section of its name, and blank `COMMON` the section
`#BLANK`, a common section the linkage editor makes once for the
whole program, as long as the longest unit makes it, however the units
were compiled.

Members are laid out in their order, each right after the one before,
with no padding, as FORTRAN H lays them out.  A `DOUBLE PRECISION`
member after an odd number of fullwords is therefore not on a
doubleword boundary; System/370 fetches it there all the same, a
little more slowly.  Order a block's members from the longest to the
shortest to keep each on its own boundary.

A named block may be given initial values by `DATA` in a `BLOCK DATA`
unit (section 5.9), or, as FORTRAN H allows, in any unit.

## EQUIVALENCE

`EQUIVALENCE` makes names share storage: each parenthesized list
names items that begin at the same byte.

```{.fortran}
      DIMENSION A(4), B(2)
      EQUIVALENCE (A(3), B(1)), (X, I)
```

Items of any types may be made equivalent, as H allows, and the bytes
are simply shared: an `INTEGER` equivalent to a `REAL` sees the REAL's
bits.  An `EQUIVALENCE` may lengthen a `COMMON` block at its end but
not before its start:

```{.fortran .error expect="EQUIVALENCE extends a COMMON block backwards"}
      PROGRAM BACK
      COMMON /C/ A(2)
      DIMENSION B(4)
      EQUIVALENCE (A(1), B(2))
      END
```

## PARAMETER

`PARAMETER` gives a name to a constant:

```{.fortran}
      PARAMETER (N = 100, M = 2*N + 1)
      PARAMETER (PI = 3.14159265, TWOPI = 2.0*PI)
      CHARACTER*(*) TITLE
      PARAMETER (TITLE = 'RESULTS')
```

The value is a constant expression: constants, names already given by
`PARAMETER`, the operators `+`, `-`, `*`, `/` and `**` (with an
integer exponent), and parentheses.  Functions are not allowed, as
FORTRAN 77 has it.  The value is converted to the name's type, which
its first letter or an earlier type statement gives.  A `CHARACTER`
named constant takes its length from its value when declared
`CHARACTER*(*)`.  FORT370 does not take `//` in a `PARAMETER`'s value:
write the constant whole.

## EXTERNAL and INTRINSIC

`EXTERNAL` names a subprogram, so that the name may be passed as an
actual argument; `INTRINSIC` names an intrinsic function for the same
purpose (section 10.5):

```{.fortran}
      EXTERNAL FCN
      INTRINSIC SIN, DSQRT
      CALL INTEG(FCN, 0.0, 1.0, R1)
      CALL INTEG(SIN, 0.0, 1.0, R2)
```

`EXTERNAL` also lets a program's own subprogram have the name of an
intrinsic function, which it then replaces in that unit.

## SAVE

`SAVE` keeps a subprogram's variables from one call to the next.
Under FORT370, as under FORTRAN H, every variable keeps its value
whether it is saved or not, so `SAVE` changes nothing; it is taken
with a list of names, a list of named blocks, `/NAME/`, or alone.

## DATA and BLOCK DATA

`DATA` gives variables, array elements, arrays and substrings their
values before the program starts:

```{.fortran}
      DATA A, B, C /1.0, 2.0, 3.0/
      DATA TABLE /100*0.0/
      DATA (V(I), I = 1, 10, 2) /5*1.0/, NAME /'NONE'/
```

`r*c` repeats the constant `c` `r` times.  An implied `DO`, as above,
names some of an array's elements.  The values must be exactly as many
as the items, and each must suit its item: a numeric constant for a
numeric item, converted to its type; a character constant for a
`CHARACTER` item, padded with blanks or cut on the right; a Hollerith
constant or a hexadecimal one (section 4.7) for an item of any type.

A `DATA` statement comes after the specifications and before the
first executable statement (section 3.5).  An item given a value by
`DATA` keeps it until the program changes it, and the program's other
storage holds whatever was there when it was loaded.

A **block data** unit gives initial values to named `COMMON`.  It holds
only specifications and `DATA`:

```{.fortran .compile}
      BLOCK DATA CONSTS
      COMMON /PHYS/ C, G, H
      DATA C, G, H /2.9979E8, 9.80665, 6.62607E-34/
      END
```

A block data unit compiled in a source of its own must still be
linked with the program.  Nothing calls it, so the linkage editor will
not find it by automatic call: name its object in the link's `SYSLIN`,
or use `INCLUDE` in the link.
