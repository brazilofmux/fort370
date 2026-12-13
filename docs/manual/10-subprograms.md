# Subprograms

## Subroutines

A **subroutine** is a program unit that begins with `SUBROUTINE` and
is executed by `CALL`:

```{.fortran .compile .run}
      PROGRAM SWAPS
      REAL A, B
      A = 1.0
      B = 2.0
      CALL SWAP(A, B)
      WRITE (6,10) A, B
   10 FORMAT (' ', 2F5.1)
      END

      SUBROUTINE SWAP(X, Y)
      REAL X, Y, T
      T = X
      X = Y
      Y = T
      END
```

```{.output}
  2.0  1.0
```

A subroutine without arguments is written and called without
parentheses, or with empty ones.  It returns to its caller at a
`RETURN` statement or its `END`.

## Functions

A **function** is a program unit that begins with `FUNCTION` and
gives a value to the expression that names it.  Its type is written
before `FUNCTION`, or given by a type statement inside it, or by its
name's first letter; a length may follow the type, `REAL*8 FUNCTION`,
or the name, `INTEGER FUNCTION F*2(I)`.  Inside the function its name
is a variable, and its value at the return is the function's value:

```{.fortran}
      REAL FUNCTION AREA(R)
      AREA = 3.14159 * R**2
      END
```

A caller gives a function's type the same way, by a type statement or
by the first letter, when it is not the implicit one: a caller of
`DOUBLE PRECISION FUNCTION DOT` declares `DOUBLE PRECISION DOT`.  A
`CHARACTER*(*)` function takes its length from the declaration in its
caller.  A function should not change its arguments or `COMMON` when
it is named in an expression whose other parts use them (section 6.5).

A **statement function** is a function of one statement, defined in
the unit that uses it, after its specifications and before its first
executable statement:

```{.fortran}
      AREA(R) = 3.14159 * R**2
      HYP(A, B) = SQRT(A*A + B*B)
```

Its dummy arguments are names local to the statement, and its
expression may use the unit's other variables, constants, functions
and earlier statement functions.

## Arguments

An actual argument is passed by its address, as in every IBM FORTRAN:
the dummy argument names the actual one's storage, and assigning to
the dummy changes it.  An argument that is a constant or an
expression is first put in storage of its own, so assigning to such a
dummy changes nothing the caller can see.

An argument's type must be the dummy's type.  FORT370 does not check
this between separately compiled units, any more than H did, and a
REAL passed to an INTEGER dummy is seen as an INTEGER's bits.

An array name passes the array, and the dummy is an array of the
dummy's own shape over the same storage (section 5.3).  An array
element passes the array from that element on, so `CALL SUB(A(5))`
gives `SUB` an array whose first element is `A(5)`.

A `CHARACTER` argument passes its length too, and a dummy declared
`CHARACTER*(*)` takes it: `LEN` gives it, as `LEN(C)` is 3 when `C` is
`'ABC'`.  A dummy with a length of its own, `CHARACTER*8 C`, uses that
length.  A Hollerith constant is passed as its characters, for a
numeric dummy, as FORTRAN IV passes it.

Two dummies that name the same actual storage, or a dummy and a
`COMMON` member that do, must not be assigned through either,
as the standard has it, and FORT370 may compile a unit as if they
were distinct.

## Procedures as arguments

A subprogram's name may be passed as an actual argument if the caller
names it in `EXTERNAL`, and a specific intrinsic function's name if
the caller names it in `INTRINSIC` (FORTRAN 77 15.9.3).  The dummy is
then a procedure, called by its dummy's name:

```{.fortran .compile .run}
      PROGRAM PASSES
      EXTERNAL CUBE
      INTRINSIC SQRT
      WRITE (6,10) APPLY(CUBE, 2.0), APPLY(SQRT, 2.0)
   10 FORMAT (' ', 2F10.5)
      END

      REAL FUNCTION APPLY(F, X)
      APPLY = F(X)
      END

      REAL FUNCTION CUBE(X)
      CUBE = X**3
      END
```

```{.output}
   8.00000   1.41421
```

The COMPLEX and COMPLEX*16 intrinsics, `CSQRT`, `CDSQRT`, `CONJG`,
`DCONJG`, `CDABS`, `DIMAG` and the rest, may be passed, and give
through the dummy what a direct call gives, to the bit.  As in FORTRAN
IV, `EXTERNAL SQRT` (or `SIN`, `CSQRT`...) with no subprogram of that
name in the source names the library's function.  A program's own
subprogram named for an intrinsic, compiled in the same source,
replaces the intrinsic wherever it is named in `EXTERNAL`.

## ENTRY

`ENTRY name (dummies)` in a subroutine or function gives it another
entry point, which a `CALL` or a reference reaches as it would a
subprogram of that name.  Execution begins at the statement after the
`ENTRY`.  Each entry has its own list of dummy arguments, and a dummy
may be used only after an entry that names it has been called.  An
`ENTRY` in a function is a function of the function's type, or of its
own type when it is given one.

## RETURN and alternate returns

`RETURN` returns to the caller.  A subroutine's dummy arguments may
include `*`, each standing for a label in the caller, and `RETURN i`
returns to the `i`th of them; `RETURN` alone, or an `i` outside the
number of them, returns normally.  The caller writes the labels as
`*l`:

```{.fortran}
      CALL READ1(IUNIT, VALUE, *90, *95)
      ...
      SUBROUTINE READ1(IU, V, *, *)
      READ (IU, *, END=8, ERR=9) V
      RETURN
    8 RETURN 1
    9 RETURN 2
      END
```

FORTRAN H's `&l` in the `CALL` is not taken; write `*l`.

## Storage and recursion

A subprogram's variables have their storage for the whole run, as
under FORTRAN H, so they keep their values from one call to the next
whether `SAVE` names them or not.  For the same reason a subprogram
cannot call itself, directly or through others: FORTRAN 77 does not
allow it, and FORT370 does not check it.

A subprogram compiled with its caller, in the same source, may be put
in line at the call when it is small; it is still a subprogram in its
own right, and other callers, compiled with it or not, call it.

## Linkage

A FORT370 program unit is called, and calls, by the OS linkage FORTRAN
H uses, so that subprograms in assembler written for H can be called
from FORTRAN and call it:

- Register 1 points to a list of the arguments' addresses, the last
  word marked with X'80'.  Register 13 points to the caller's 72-byte
  save area, 14 holds the return address and 15 the entry point.
- A function returns its value in register 0 for `INTEGER` and
  `LOGICAL`, floating register 0 for `REAL` and `DOUBLE PRECISION`,
  and floating registers 0 and 2 for `COMPLEX`.  Register 15 is 0 on
  return.
- A named `COMMON` block is a control section of the block's name,
  and blank `COMMON` the section `#BLANK`.

FORT370's linkage differs from H's in three places:

- **Character lengths.**  For each `CHARACTER` argument a word holding
  its length is added to the end of the list, in the order of the
  arguments, and the X'80' is on the last of them.  A call without
  `CHARACTER` arguments has none.
- **Alternate returns.**  `RETURN i` returns `i` in register 0 and 0
  in register 15; H returns `4*i` in register 15.
- **The run time's stack.**  FORT370's run time is C, and keeps the
  address of its stack at offset 76 of each save area.  An assembler
  routine that calls a FORTRAN subprogram must copy that word from its
  caller's save area into its own; one that only is called need do
  nothing.

The main program must be FORTRAN: its entry point starts the run time.
