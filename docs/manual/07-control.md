# Control statements

Statements are executed in the order of the source, except where a
control statement says otherwise (FORTRAN 77 chapter 11).

## GO TO

The **unconditional** `GO TO l` goes to the statement labelled `l`.

The **computed** `GO TO (l1, l2, ..., ln), i` goes to the `i`th label
of its list.  When `i` is less than 1 or more than `n`, it goes on to
the next statement, as FORTRAN 77 has it.  The comma before `i` may be
left out.

The **assigned** `GO TO v` goes to the label last given the integer
variable `v` by `ASSIGN l TO v`; a list of the labels it may be,
`GO TO v, (l1, l2, ...)`, may follow it.  `ASSIGN` may also give `v`
the label of a `FORMAT`, for a `READ` or `WRITE` to use as its format.
A variable given a label by `ASSIGN` holds no integer value a program
can use.

A `GO TO` may leave a `DO` loop or an `IF` block at any point, but may
not go into one from outside it.  (FORTRAN IV's extended range, a
jump out of the innermost loop and back into it, compiles as such a
program means it.)  A jump into a loop from before the loop is an
error:

```{.fortran .error expect="a jump from before a DO loop into its range"}
      PROGRAM INTO
      GO TO 10
      DO 20 I = 1, 5
   10 X = 1.0
   20 CONTINUE
      END
```

## The arithmetic IF

`IF (e) l1, l2, l3` goes to `l1`, `l2` or `l3` as the integer or real
value `e` is less than zero, zero, or greater than zero.  Two of the
labels may be the same.

## The logical IF

`IF (e) s` executes the statement `s` if the logical value `e` is
true.  `s` may be any executable statement but a `DO`, a block `IF`
statement, an `END`, or another logical `IF`:

```{.fortran .error expect="a logical IF's statement cannot be a DO"}
      PROGRAM NODO
      IF (X .GT. 1.0) DO 10 I = 1, 2
   10 CONTINUE
      END
```

## The block IF

A **block IF** chooses one of several blocks of statements:

```{.fortran}
      IF (e1) THEN
         block 1
      ELSE IF (e2) THEN
         block 2
      ELSE
         block 3
      END IF
```

The first block whose condition is true is executed, or the `ELSE`
block when none is; then the statement after `END IF`.  There may be
any number of `ELSE IF` blocks, and the `ELSE` block may be left out.
`ENDIF` and `ELSEIF` may be written as one word, as blanks mean
nothing.  Blocks and `DO` loops nest inside one another, each wholly
inside the other.

## DO

A **DO loop** executes the statements of its range a counted number of
times:

```{.fortran}
      DO 10 I = m1, m2, m3
         ...
   10 CONTINUE
```

The range runs from the statement after the `DO` to the terminal
statement, the one labelled `10`, and includes it.  The **DO
variable** `I` is an integer, real or double precision variable, and
`m1`, `m2` and `m3` are expressions of any of those types; `m3` may
be left out, and is then 1.  A comma may follow the label:
`DO 10, I = 1, N`.

As FORTRAN 77 has it (11.10.3), the loop is counted before it starts:
the **iteration count** is `MAX(INT((m2 - m1 + m3) / m3), 0)`, worked
out from the values `m1`, `m2` and `m3` have when the `DO` is
executed.  A loop whose count is zero is not executed at all, where
FORTRAN H would run its range once (section 1.5).  Changing `N` in
the range of `DO 10 I = 1, N` does not change how many times the
loop runs.  The DO variable is set to `m1` and stepped by `m3` after
each pass, and when the loop is done it holds the value it would have
had on the pass after the last: after `DO 10 I = 1, 5` it is 6.

The DO variable must not be changed within the range.  FORT370 does
not check this, and a program that does it gets unpredictable
results.  `m3` must not be zero, and FORT370 does not check that either.  A real or double precision DO
variable is counted as the standard says, so `DO 10 X = 0.0, 1.0, 0.1`
may run ten or eleven times, as the rounding of 0.1 falls.

By the standard, the terminal statement may be any executable
statement but an
unconditional or assigned `GO TO`, an arithmetic `IF`, a block `IF`,
`ELSE IF`, `ELSE`, `END IF`, `RETURN`, `STOP`, `END` or another `DO`.
`CONTINUE` is the usual one.  Two or more loops may end on the same
statement; the inner loop must lie wholly within the outer.

```{.fortran .error expect="DO 10 is never closed by a statement labelled 10"}
      PROGRAM CROSS
      DO 10 I = 1, 5
      DO 20 J = 1, 5
   10 CONTINUE
   20 CONTINUE
      END
```

From MIL-STD-1753, a DO loop may end with `END DO`, labelled or not,
and as VAX FORTRAN has it, the label may be left out of the `DO` when
`END DO` ends the loop.  `DO WHILE (e)` executes its range as long as
the logical `e` is true when tested, before each pass:

```{.fortran .compile .run}
      PROGRAM LOOPS
      INTEGER N, K
      N = 27
      K = 0
      DO WHILE (N .NE. 1)
         IF (MOD(N, 2) .EQ. 0) THEN
            N = N / 2
         ELSE
            N = 3*N + 1
         END IF
         K = K + 1
      END DO
      DO 10, I = 1, 3
         WRITE (6,20) I, K
   10 CONTINUE
   20 FORMAT (' PASS', I2, ':', I4, ' STEPS')
      END
```

```{.output}
PASS 1: 111 STEPS
PASS 2: 111 STEPS
PASS 3: 111 STEPS
```

A labelled `DO WHILE`, `DO 10 WHILE (e)`, ends at the statement with
the label, as a counted loop does.  Fortran 90's `CYCLE` and `EXIT`
are not taken: use a `GO TO`.

## CONTINUE

`CONTINUE` does nothing.  It is the usual terminal statement of a `DO`
loop, and a place to put a label.

## STOP and PAUSE

`STOP` ends the program.  `STOP n`, with `n` from 0 to 4095, ends
it with `n` as the step's return code, which the job's later steps may
test with `COND`; `STOP 'text'` and `STOP` alone end it with return
code 0.  Files are closed as at the end of the program.

`PAUSE`, `PAUSE n` and `PAUSE 'text'` write `PAUSE` and `n` or the
text to `SYSTERM`, and the program goes on.  FORTRAN H's `PAUSE`
waited for the operator's reply at the console; a batch program here
does not wait.

## END

`END` ends a program unit.  Reached in the main program it ends the
program as `STOP` does; reached in a subprogram it returns as
`RETURN` does.
