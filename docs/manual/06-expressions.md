# Expressions and assignment

## Arithmetic expressions

The arithmetic operators, from the first done to the last:

| Operator | | |
|---|---|---|
| `**` | exponentiation | from the right: `A**B**C` is `A**(B**C)` |
| `*`, `/` | multiplication, division | from the left |
| `+`, `-` | addition, subtraction, and the signs | from the left |

So `-A**2` is `-(A**2)`, and `A/B*C` is `(A/B)*C`.  Parentheses group
as usual.  FORTRAN 77 does not let two operators stand together;
FORT370, as VAX FORTRAN does, takes a sign right after
another operator, `A*-B` and `2**-1`, as applying to what follows it.

An operation on two operands of one type gives that type.  On two of
different types, the operand of the lower type is converted to the
higher first, in this order:

    INTEGER*2, INTEGER  <  REAL  <  DOUBLE PRECISION
                           COMPLEX  <  COMPLEX*16

`COMPLEX` with `DOUBLE PRECISION` gives `COMPLEX*16`, as in H.
`INTEGER*2` and `LOGICAL*1` are fullwords in an expression.

**Integer division** truncates toward zero: `7/2` is 3, `-7/2` is -3,
and `2/3*3` is 0.  An integer overflow wraps without a message; an
integer division by zero is FORTLIB's `IHC209I` (chapter 12).

**Exponentiation.**  `X**I` with an integer `I` is repeated
multiplication, as in H, and `X**(-I)` is `1/X**I`.  `I**J` of two
integers is an integer: `2**10` is 1024, and `2**(-1)` is 0.  `X**Y`
with a REAL or DOUBLE PRECISION `Y` is `EXP(Y*LOG(X))`.  As in
FORTLIB, a negative `X` is `ALOG`'s error and gives the power of `|X|`,
and a zero base with an exponent not positive is an error and gives
zero, for an integer exponent too (chapter 12).  A `COMPLEX` base
takes an integer or a complex exponent.

## Relational expressions

A relational expression compares two values and is `LOGICAL`:

| Operator | Meaning |
|---|---|
| `.LT.` | less than |
| `.LE.` | less than or equal |
| `.EQ.` | equal |
| `.NE.` | not equal |
| `.GT.` | greater than |
| `.GE.` | greater than or equal |

Arithmetic values of different types are converted as for an
arithmetic operation, and then compared.  `COMPLEX` values may be
compared only for `.EQ.` and `.NE.`  The symbols `<`, `<=`, `==` and
the rest are Fortran 90's and are not taken.

Two `CHARACTER` values are compared character by character in EBCDIC's
order, the shorter first padded on the right with blanks: `'AB' .EQ.
'AB  '` is true.  In EBCDIC the blank comes first, then the lower-case
letters, the upper-case letters, and the digits last, so `'A1' .LT.
'AB'` is false here, where it would be true in ASCII.  The intrinsic
functions `LLT`, `LLE`, `LGT` and `LGE` compare in ASCII's order
instead (section 11.6).

## Logical expressions

The logical operators, from the first done to the last, all after the
relational ones:

| Operator | Value |
|---|---|
| `.NOT.` | true if its operand is false |
| `.AND.` | true if both are true |
| `.OR.` | true if either is true |
| `.EQV.`, `.NEQV.` | true if the two are the same, or are different |

As VAX FORTRAN does, FORT370 also takes `.XOR.` for `.NEQV.`; `.EQ.`
and `.NE.` between two `LOGICAL` values for `.EQV.` and `.NEQV.`; and
`.AND.`, `.OR.`, `.NOT.`, `.EQV.` and `.NEQV.` between `INTEGER`
values, which then work bit by bit, as `IAND`, `IOR`, `NOT` and `IEOR`
do (section 11.7), and give an `INTEGER`.

```{.fortran .compile .run}
      PROGRAM LOGIC
      LOGICAL P, Q
      P = .TRUE.
      Q = 3 .GT. 4
      WRITE (6,10) P .AND. Q, P .OR. Q, P .NEQV. Q, .NOT. P
      WRITE (6,20) 12 .AND. 10, 12 .OR. 3
   10 FORMAT (' ', 4L2)
   20 FORMAT (' ', 2I4)
      END
```

```{.output}
 F T T F
   8  15
```

## Character expressions

`//` joins two `CHARACTER` values: `'ABC' // 'DE'` is `'ABCDE'`.  A
**substring** is part of a character variable or array element,
`NAME(I:J)` the characters from the `I`th to the `J`th, numbered from
1; `NAME(:J)` begins at the first and `NAME(I:)` ends at the last.  A
substring may stand wherever a variable may, on either side of an
assignment.  Its bounds are not checked when the program runs.

```{.fortran .compile .run}
      PROGRAM PIECES
      CHARACTER*12 WORD, OUT
      WORD = 'FORTRAN'
      OUT = WORD(1:4) // '-' // WORD(5:)
      OUT(10:) = 'IV'
      WRITE (6,10) OUT, LEN(OUT), INDEX(OUT, '-')
   10 FORMAT (' ', A, '|', 2I3)
      END
```

```{.output}
FORT-RAN IV | 12  5
```

## Evaluation

FORT370 may evaluate an expression in any order that gives the same
value in mathematics, as the standard allows (6.6), but it keeps the
order that parentheses give.  A function
named in an expression may not be called at all if the value is not
needed, and a function that changes its arguments or `COMMON` should
not be named twice in a statement whose value depends on the order.
`A .AND. F(X)` may call `F` even when `A` is false.

A computation whose result is never used is not done at all, an
integer division among them: `I = J/0` with `I` never used again is
not an error.

## Assignment

`v = e` assigns the value of `e` to `v`, a variable, an array element
or a substring.

An arithmetic `e` is converted to `v`'s type: to an integer by
truncation toward zero (`I = -2.7` gives -2); to a REAL from DOUBLE
PRECISION by dropping the low half, as H does; to a COMPLEX from a real value
with an imaginary part of zero; and from a COMPLEX by taking its real
part.  A value too large for an `INTEGER` gives an unpredictable
result, as on H; one too large for an `INTEGER*2` keeps its low
sixteen bits.

A `LOGICAL` `v` takes a `LOGICAL` `e`.  A `CHARACTER` `v` takes a
`CHARACTER` `e`, padded with blanks on the right if shorter and cut on
the right if longer.  A character value cannot be assigned to a
numeric variable, nor a numeric value to a `CHARACTER` one: under
FORTRAN 77 text in a numeric variable is read with `A` editing or
given by `DATA`.

```{.fortran .error expect="CHARACTER value where a numeric one is needed"}
      PROGRAM HOLLER
      INTEGER WORD
      WORD = 'ABCD'
      END
```
