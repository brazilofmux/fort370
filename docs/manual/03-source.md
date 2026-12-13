# The source program

## Lines

A source is lines of the fixed form, the form of the punched card,
FORTRAN 77's and FORTRAN IV's alike (FORTRAN 77 3.2):

| Columns | |
|---|---|
| 1-5 | the statement's label, if it has one |
| 6 | blank or `0` on a statement's first line; any other character marks a continuation line |
| 7-72 | the statement |
| 73-80 | ignored: the card's sequence number, if any |

A line with `C`, `c` or `*` in column 1 is a comment, as is a line
with nothing on it but blanks.  So is a line with `D` in column 1,
which some compilers take as a debugging line to be compiled on
request; FORT370 never compiles it.  On any line, a `!` outside a
character constant begins a comment that runs to the end of the line.

A line shorter than 72 columns is taken as if blanks filled it out,
and a tab in columns 1 to 6 moves to column 7, as VAX FORTRAN has it:
a digit 1 to 9 just after the tab marks a continuation line.

A statement is its first line and any continuation lines after it,
up to 8192 characters of statement in all.  FORTRAN 77 allows 19
continuation lines; FORT370 takes any number that fit.  Comment lines
may stand between a statement's lines.  More than one statement may
share a line, separated by `;`, though the listing gives them one ISN.

```{.fortran .compile .run}
C     A COMMENT LINE, AND A STATEMENT ON THREE LINES
      PROGRAM CARDS
      TOTAL = 1.0 +
     1        2.0 +
     2        3.0
      WRITE (6,10) TOTAL    ! A COMMENT AFTER A STATEMENT
   10 FORMAT (' TOTAL', F6.1)
      END
```

```{.output}
TOTAL   6.0
```

Blanks mean nothing outside a character constant, a Hollerith
constant and the `H` edit descriptor: `GO TO`, `GOTO` and `G O T O`
are one statement, and `DO 10 I = 1, 5` begins a loop while
`DO 10 I = 1. 5` assigns 1.5 to the variable `DO10I`.  Lower-case
letters are the upper-case ones, again outside character constants.

There are no reserved words.  `IF`, `DO`, `END` and `FORMAT` are names
like any others where a name is wanted, as the standard has it.

## Names

A name is a letter followed by up to 30 more letters, digits, `$` or
`_`.  FORTRAN 77 allows six letters and digits, and FORTRAN H allows
`$` as a letter; the rest is FORT370's.  Only the first 31 characters
of a longer name count, so two names that agree in their first 31 are
one name.

A name with storage on MVS is a different matter.  A program unit's
name, a `COMMON` block's and an `ENTRY`'s become names the linkage
editor sees, and it keeps eight characters: two subprograms in one
source whose names agree in their first eight are refused.  An
external name may not begin with `F77`, the run time's own names, and
the main program is always the section `F77MAIN`.

## Statement labels

A label is one to five digits in columns 1 to 5, anywhere among them,
and leading zeros are not part of it: `00010` is `10`.  Each label
belongs to one statement of its program unit, and a label that is
referred to must be on a statement there:

```{.fortran .error expect="statement label 10 is on two statements"}
      PROGRAM TWICE
      GO TO 10
   10 X = 1.0
   10 X = 2.0
      END
```

## Program units

A source is any number of program units, one after another, each ended
by its `END` statement:

- the main program, which begins with a `PROGRAM` statement or with
  no header at all.  A source may have one.  Its name, if it has one,
  is for the reader: the main program is `F77MAIN` on MVS.
- a `SUBROUTINE`, called by `CALL` (chapter 10).
- a `FUNCTION`, its type before the word `FUNCTION` or by its name's
  first letter, called from an expression (chapter 10).
- a `BLOCK DATA`, with or without a name, which gives initial values
  to variables in named `COMMON` (section 5.9).

A subprogram may have other entries, each an `ENTRY` statement
(chapter 10).  Each program unit is compiled on its own, in the order
of the source, and it may be in a source of its own: a main program
and its subprograms need not be compiled together.

## The order of statements

Within a program unit, statements come in this order (FORTRAN 77
3.5):

1. The unit's header: `PROGRAM`, `FUNCTION`, `SUBROUTINE` or
   `BLOCK DATA`.
2. `IMPLICIT` statements.
3. The other specifications in any order: type statements,
   `DIMENSION`, `COMMON`, `EQUIVALENCE`, `EXTERNAL`, `INTRINSIC`,
   `SAVE` and `NAMELIST`.  `PARAMETER` statements may come among
   them or among the `IMPLICIT` statements, so long as each comes
   before the first use of its names.
4. `DATA` statements.
5. Statement function definitions.
6. The executable statements, and `DEFINE FILE`.
7. `END`.

`FORMAT` and `ENTRY` statements may stand anywhere between the header
and `END`, and comment lines anywhere at all.

A specification after the first executable statement is an error,
since the statements before it have already used its names:

```{.fortran .error expect="a type statement after the first executable statement"}
      SUBROUTINE LATE(Y)
      A = Y
      INTEGER A
      Y = A
      END
```

FORTRAN 77 and FORTRAN H also let a `DATA` statement stand among the
executable statements.  FORT370 does not: it wants `DATA` before the
first executable statement, and refuses one after it.

## INCLUDE

`INCLUDE` copies a text into the source in its place, as MIL-STD-1753
has it.  It is a line of its own, written in any of three ways:

```{.fortran}
      INCLUDE 'COMMON'
      INCLUDE (COMMON)
      INCLUDE COMMON
```

On MVS the text is the member of that name in the PDS on the compile
step's `SYSLIB` DD.  A directory and an extension are dropped from the
name and its letters made capitals, so that `INCLUDE 'inc/common.inc'`
is the member `COMMON`, and a source and its texts written on a host
move to MVS unchanged.  On a host the text is the file of that name,
beside the source or in the current directory, as written or in lower
case, with or without `.f`, `.for` or `.inc`.

The text is lines of the fixed form, statements or parts of the unit
including it.  A text may include another, but not one it is being
read from.  A message about a line of an included text names the
member and gives the line's number in it.
