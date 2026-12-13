# Format specifications

A format says how a formatted `READ` or `WRITE` edits its items to and
from characters.  It is a `FORMAT` statement, referred to by its
label, or the same text in a character constant, variable or array:

          WRITE (6,10) I, X
       10 FORMAT (' I =', I5, ', X =', F8.3)
          WRITE (6,'('' I ='', I5, '', X ='', F8.3)') I, X

A format is a list of edit descriptors in parentheses, separated by
commas.  A comma may be left out where IBM's compilers let it be left
out, before and after a `/` and after an `nH` or a string among them.
Blanks mean nothing in a format outside its strings: `( 3I 2)` is
`(3I2)`.  FORT370 checks a `FORMAT` statement, and a format in a
character constant, when it compiles them, and a format in a variable
when the statement uses it; a format certainly wrong, `(HI,MOM)`, is
an error at the one time or the other.

## Data edit descriptors

Each item of the list takes the next **data edit descriptor**.  In
the table `w` is the field's width, `d` the digits after the decimal
point, `m` the least digits, and `e` the exponent's digits:

| Descriptor | Edits |
|---|---|
| `Iw`, `Iw.m` | an integer; `Iw.m` writes at least `m` digits |
| `Fw.d` | a real, as `-ddd.ddd` |
| `Ew.d`, `Ew.dEe` | a real, as `0.ddddE+ee` |
| `Dw.d` | a real, as `0.ddddD+ee` |
| `Gw.d`, `Gw.dEe` | a real, as `F` or `E` as its size makes best |
| `Lw` | a logical, as `T` or `F` |
| `Aw`, `A` | characters; `A` alone takes the item's length |
| `Zw`, `Z` | any item but a `CHARACTER` one, its bytes in hexadecimal |

`E`, `F`, `D` and `G` edit `REAL`, `DOUBLE PRECISION` and `COMPLEX`
items alike; a `COMPLEX` item takes two descriptors, the real part and
the imaginary.  A descriptor may be preceded by a repeat count,
`3F10.2`, and a list of descriptors in parentheses by one, `2(I3,
F6.1)`.

**Output.**  A number is written right-justified in its field.  A
field too narrow for the number is filled with asterisks.  `E`, `F`,
`D` and `G` write the value's own digits, rounded at the last digit
written, a half away from zero.  `Iw` writes no leading zeros, and
`Iw.0` of zero writes blanks.  `Aw` writes the item's characters,
padded on the left with blanks to `w`, or its first `w` if it is
longer.  `Lw` writes `T` or `F` at the right of its field.

**Input.**  A field's blanks are ignored, unless `BZ` or `BLANK='ZERO'`
makes them zeros; a field of blanks is zero.  A real field may have a
decimal point, which overrides `d`, and an exponent, `E`, `D` or a
sign alone: `1.5E3`, `15+2` with `F4.1`.  A field past the end of the
record is read as blanks.  `Aw` reads `w` characters, the rightmost
of them if the item is shorter, or pads them with blanks on the right
if it is longer.  `Lw` reads a field whose first letter after any
blanks and a period is `T` or `F`.

**Hexadecimal.**  `Zw` is FORTRAN H's.  On output it writes the item's
bytes in hexadecimal, leading zeros kept: blanks on the left of a field
wider than the item, and the rightmost digits in one narrower (`Z4` of
1.0 is `0000`).  A `COMPLEX` item is two `REAL` ones.  On input blanks
are zeros wherever they are, the digits are right-justified in the
item, the leftmost are lost from a field too wide, and a minus sign
sets the item's sign bit.

**Text in numeric items.**  As in FORTRAN IV, `A` editing may read
characters into a numeric item and write them from one: an `INTEGER`
or `REAL` holds four characters, a `DOUBLE PRECISION` eight.

## Control and character edit descriptors

| Descriptor | Effect |
|---|---|
| `'text'` | writes the text; an apostrophe within it is written twice |
| `nHtext` | writes the `n` characters after the `H` |
| `nX` | skips `n` positions: blanks on output |
| `Tc` | moves to position `c` of the record |
| `TLn`, `TRn` | moves `n` positions left or right |
| `/` | ends the record and begins the next |
| `:` | ends the format if no items remain |
| `kP` | a scale factor, `k`, for the `E`, `F`, `D` and `G` after it |
| `SP`, `SS`, `S` | writes a `+` on positive numbers, or not |
| `BN`, `BZ` | blanks in input fields mean nothing, or zero |

A scale factor `kP` holds until the next one.  On output it multiplies
an `F` field's value by 10 to the `k`, and moves an `E` or `D` field's
point `k` places right, the exponent changed to suit: `1PE12.4` writes
`1.2346E+03`.  On input it divides a field without an exponent by 10
to the `k`.

## Formats and records

A `READ` or `WRITE` begins a record, and its format works through its
descriptors as the list's items need them.  Text and control
descriptors are carried out as they come; each data descriptor takes
an item.  When the list is done, output stops at the next data
descriptor or at a `:`; when the format's last `)` is reached with
items left, the record ends and the format begins again from the
group whose `(` matches the last `)` but one, or from the beginning,
with that group's repeat count.  A format with no data descriptor at
all, given items to transfer, is an error.

```{.fortran .compile .run}
      PROGRAM EDITS
      X = 1234.5678
      I = -42
      WRITE (6,10) I, I, X, X, X, X
      WRITE (6,20) 'PI', 3.14159
   10 FORMAT (' ', I6, I6.4, F10.3, E12.4, G12.4, 1PE12.4)
   20 FORMAT (' NAME', T12, 'VALUE' / ' ', A, T12, F5.1)
      END
```

```{.output}
   -42 -0042  1234.568  0.1235E+04   1235.      1.2346E+03
NAME      VALUE
PI          3.1
```

Printed records begin with their carriage control character (section
8.1), which `' '` or `1X` gives in each format above.
