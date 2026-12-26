# Changes

One entry per release, newest first. A release is named by its date and
tagged `vYYYY.MM.DD` (a second the same day `vYYYY.MM.DD.1`); the tag's
message carries what it brought and, once the compiler runs on the
guest, the SHA256 of its MVS package. Each entry
names the fort370 commit it was built from, so `git log` between two
entries has the detail. Host binaries for Linux, macOS and Windows come
with each release, built and checked by CI on their own platforms.

## Not yet released

- ERR= and IOSTAT= take an error wherever in the statement it comes, in
  a WRITE as in a READ: a field that is no number, a LOGICAL field with
  no T or F, a unit with no DD, a record too short for the list or too
  long for the file, a format that is wrong.  Most of these ended the
  program, ERR= or no; a bad number was read as far as it went and said
  nothing.  A WRITE's ERR= and IOSTAT= did nothing at all: IOSTAT= was
  not set.  The item in error keeps its value.  (FORTRAN H reports these
  and goes on, ERR= or no.)  The program needs compiling again.
- A character that is no digit in a numeric field, with neither, is
  FORTRAN H's IHC215I, and counts as a zero: 12X45 read by I5 is 12045,
  where it was 12 without a word.  The tenth ends the program with
  return code 16, as on H.
- A LOGICAL field that begins with neither T nor F is read as FORTRAN H
  reads it, by the first T or F in it, .FALSE. without one.  It ended
  the program.

## 2026-12-26

Tagged `v2026.12.26`: the end of a file in a READ, reported as FORTRAN H
reports it, and END= and IOSTAT= taken wherever it comes.
Built from `f6db063`: FORT370.xmit SHA256 `874a0e8840e2903e…`,
646,160 bytes; F77RT.xmit SHA256 `12b0f459ca281f2a…`, 635,120 bytes;
F77RT.upd SHA256 `fadaf765fd08eb37…`, 652,160 bytes; FORT370.aws
SHA256 `aa66211bbc1b50c2…`, 1,283,063 bytes.  All 192 FCVS programs,
134 tests, the limit programs, the 600K source and the 85-deep
nesting test compile on the guest to the host's assembler, byte for
byte; the FCVS runs 3346 tests passed and the 2 failed by design; the
tape restores, and programs compiled from it run.

- A READ that meets the end of the data set with neither END= nor
  IOSTAT= ends the program as FORTRAN H's does: IHC900I and IHC217I,
  with the unit, the traceback and the summary on FT06F001, and return
  code 16.  It was return code 2 and one line on SYSTERM, `f77: end of
  file on READ`, which a GO step with no SYSTERM DD did not show at all
  (reported by Ed Liss).  A job that tests the GO step for 2 at the end
  of its input needs END= in the program, or 16 in its COND.
- A READ whose data ends part way through its list goes to its END=,
  and sets IOSTAT= to -1, as on FORTRAN H; the items not reached keep
  their values.  `READ (5,*,END=90) I, J` with one value left ended the
  program.
- READ with IOSTAT= and no END=, at the end of the file, sets it to -1
  and leaves the list as it was.  A list-directed READ or a NAMELIST
  ended the program, and a formatted one set its items to zero.
- READ with ERR= and neither END= nor IOSTAT= ends the program at the
  end of the file, IHC217I, as on H.  It went on, its items zero.
  These need the program compiled again, but for IOSTAT= alone, which
  linking it again with the new library puts right.
- The runtime's other fatal messages (`f77: unit 44 (DD FT44F001) is
  not open for READ`, a bad input field, a bad format) go to FT06F001
  among the program's output, where they went to SYSTERM; their text
  and return code 2 are as they were.  Without an FT06F001 they go to
  SYSPRINT, as unit 6 does.  PAUSE and unit 0 still write to SYSTERM.

## 2026-12-13

Tagged `v2026.12.13`: the FORT370 Language Reference, and the bugs
found while writing it.
Built from `da76746`: FORT370.xmit SHA256 `fa019b6e7421e9d4…`,
646,080 bytes; F77RT.xmit SHA256 `22203f3392c4ed36…`, 634,640 bytes;
F77RT.upd SHA256 `6bf684df61256e84…`, 651,440 bytes; FORT370.aws
SHA256 `256524409da5d68a…`, 1,282,543 bytes.  All 192 FCVS programs,
132 tests, the limit programs, the 600K source and the 85-deep
nesting test compile on the guest to the host's assembler, byte for
byte; the FCVS runs 3346 tests passed and the 2 failed by design; the
tape restores, and programs compiled from it run.  The PDF of the
manual, fort370-manual.pdf, is a release asset and in fort370-mvs.zip.

- The FORT370 Language Reference, docs/manual: the language as FORT370
  takes it, chapter by chapter, beside FORTRAN 77 and FORTRAN H, with
  the limits in an appendix.  Every example in it is compiled and held
  to its return code and message (`make test`), and every one that
  runs was run on MVS 3.8j and printed what the manual shows
  (`make manual-run`).  `make manual` builds it as HTML and PDF; the
  PDF, fort370-manual.pdf, is in the release and in fort370-mvs.zip.
- A COMMON block is a common section (COM), as FORTRAN H's are, where
  it was a CSECT.  Units compiled in separate jobs and linked together
  each brought their own copy of a block and the linkage editor kept
  the first: a separately compiled BLOCK DATA's values were lost, and a
  unit declaring the block longer wrote past it.  Now the linkage
  editor makes one block, as long as the longest, and a BLOCK DATA's
  values are in it.  Units compiled in one source were not affected.
- `.AND.`, `.OR.`, `.NOT.`, `.EQV.` and `.NEQV.` between INTEGER
  values give an INTEGER, bit by bit, as VAX FORTRAN's do: `12 .AND.
  10` is 8, where it printed T, and `.NOT. 12` is -13.
- Refused now, where they compiled to something undefined: a type
  statement, DIMENSION, EXTERNAL or INTRINSIC after the first
  executable statement; a label on two statements; an integer
  constant past 2147483647; a DO, an IF, ELSE, END IF, END DO or END
  as a logical IF's statement; a jump from before a DO loop into its
  range.  None of the 192 FCVS programs or the tests is affected.
- From pli370, which runs on fort370's back end: LICM takes a loop's
  body from all its back edges (a store on the path to one latch could
  be missed); a base address made inside a loop is copied to the
  preheader before an instruction using it is hoisted; and the 64-bit
  millicode takes S/370's word order on the guest.  No Fortran result
  changes: fusedlv's code is shorter, and nothing else of FCVS or the
  tests compiles differently.

## 2026-11-03

Tagged `v2026.11.03`: the variable's name beside each storage operand
in LIST and the generated assembler (issue #37), and the first fixes
from reports against the released compiler (issues #38 and #39).
Built from `320c623`: FORT370.xmit SHA256 `9786eff6e6918462…`,
632,320 bytes; F77RT.xmit SHA256 `cc7299cfc015305b…`, 634,640 bytes;
F77RT.upd SHA256 `6b40d367a50d162c…`, 651,440 bytes; FORT370.aws
SHA256 `725697e76a5d8b8e…`, 1,268,887 bytes.  All 192 FCVS programs,
131 tests, the limit programs, the 600K source and the 85-deep
nesting test compile on the guest to the host's assembler, byte for
byte; the FCVS runs 3346 tests passed and the 2 failed by design.

- LIST, and the assembler FORT370 writes, name the variable beside an
  operand that refers to one, as H's LIST does: a local, a COMMON
  member, a SAVE or DATA variable, an array element.  A dummy, reached
  through a register, has none, as on H.  The object is unchanged.
- FORMAT(I10.20), m greater than w in Iw.m, is an error; it printed
  asterisks.
- PRINT and READ with a format need the comma before the list: PRINT *
  1234 printed 1234.
- An I/O statement in a function referenced in another's I/O list (F77
  forbids it) lost the outer statement's record and ran on with 0; the
  program now stops with a message and 2.
- A unit with more call arguments than the compiler's pool holds (137
  calls of 60 arguments, on the guest) compiled to wrong addresses; it
  stops with return code 12, as for any table too small.
- INSTALL: IND$FILE is much faster into a large block size.

## 2026-10-26

Tagged `v2026.10.26`: FORTRAN H's parameter lists and its second code
base past 4K (issue #18), the code a fifth smaller; the DOUBLE
PRECISION functions in assembler, two to three times faster with the
same results, and DSIN and DCOS rounded once (issue #3).  Built from
`b8d8a1b`: FORT370.xmit SHA256 `97a7ee1ba98f124f…`, 631,840 bytes;
F77RT.xmit SHA256 `2d4897ea76084977…`, 632,720 bytes; F77RT.upd SHA256
`94adc8c368cc6def…`, 649,520 bytes; FORT370.aws SHA256
`1c2873d04ebdc56d…`, 1,266,441 bytes.  All 192 FCVS programs, 130
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- A CALL's parameter list is built once, as H builds it: one for each
  call, in the static area, the address of a local, a COMMON member, a
  constant, an expression's temporary or a procedure assembled there,
  and only an address known at run time (a dummy passed on, an element
  at a computed subscript) stored at the call.  The runtime's calls
  the same: a WRITE's beginning was seven instructions and is three.
- Code past 4K has a second base register, as H's: only a branch 8K
  away or more loads its address from the pool.
- Over the FCVS the object code is 22.7% smaller (1,539,319 bytes to
  1,190,533) and has about 28% fewer instructions.
- DSQRT, DEXP, DLOG, DLOG10, DSIN, DCOS, DTAN, DATAN, DATAN2, DASIN,
  DACOS, DSINH, DCOSH, DTANH and X**Y are in assembler, the same
  operations as the C they came from, so the same results, without
  its calls: DSQRT 0.43 s for 200,000 calls to 0.13, DTAN 1.14 to
  0.35, DASIN 1.61 to 0.69, X**Y 1.47 to 0.62; FORTLIB's take 0.04 to
  0.15 (bench/results-math-2026-10-26.txt, bench/mathtime.py).
- DSIN and DCOS were up to 2.4 units off; they are within half a unit
  at every argument tested, reduced as DTAN is and their final sum
  rounded once.  FORTLIB's are off by tens of thousands of units at
  |x| <= 50; its DTAN by 175 in its first period, and its X**Y in the
  last digit five times in six, measured against mpmath.
- DLOG of an unnormalized argument called itself until the stack ran
  out (a multiplication by 1.0 that cc370 folds away); it normalizes.

## 2026-10-25

Tagged `v2026.10.25`: FORTRAN H's return codes (issue #33), its
options from PARM (issue #35) and its listing, with XREF, MAP and LIST
(issue #34); the package on a tape for Hercules (issue #36); and a
unit with initial values in a type statement kept out of line (issue
#32).  Built from `ffafb95`: FORT370.xmit SHA256 `2193f6f6b6292ceb…`,
631,120 bytes; F77RT.xmit SHA256 `3ff63e1acd8a689a…`, 615,440 bytes;
F77RT.upd SHA256 `3938d42fbd52fdce…`, 631,360 bytes; FORT370.aws
SHA256 `7617d2eb96753276…`, 1,248,481 bytes.  All 192 FCVS programs,
122 tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K.  The
FCVS's assembler is 2026-10-24.1's, byte for byte, so its runs (3346
passed, 2 failed by design) stand.

- FORT370 ends with the worst severity it reported, as IBM's compilers
  do: 0 clean, 4 warnings, 8 errors, 12 a unit too large for a table,
  16 no compile at all.  It ended with 1 for any error.  A source with
  no END statement is now a warning.  F77CLG goes on after a 4, as
  FORTHCLG does, and stops at an 8.
- FORTRAN H's options, with H's names and defaults, come from PARM (on
  a host, -p): SOURCE/NOSOURCE, LINECNT, XREF, MAP and LIST act; the
  rest are taken and shown.  An option H does not have is a warning.
- The listing, on SYSPRINT (on a host, -l FILE), is laid out as H's:
  a heading per page, the options, the source with H's ISNs, each
  message under its ISN with its severity, and the statistics.  XREF
  gives each name and label with the ISNs that use them, in H's order;
  MAP each name's type, storage and bounds; LIST the unit's generated
  assembler.  The messages still go to SYSTERM too.  F77CLG's SYSPRINT
  has the DCB the listing needs.  The FCVS JCL zip is regenerated for
  it.
- FORT370.aws: both libraries, IEBCOPY unloaded, and F77CLG, on a
  standard-label tape, volume FORT70.  Mounted on Hercules, one
  IEBCOPY job restores them, with no file transfer (INSTALL-MVS.txt,
  section 0).
- INTEGER L/1/ in a subprogram small enough to put in line: L began
  at 0, not 1, in its caller.  A type statement's initial values now
  keep its unit out of line, as DATA does (MV410's PRINTTREE).

## 2026-10-24.1

Tagged `v2026.10.24.1`: the COMPLEX and COMPLEX*16 functions check
their arguments as FORTLIB does (issue #30); F77CLG run several times
in one job (issue #31); and the rest of the survey of the numbers
(issue #20): list-directed and internal conversions, and integer
overflow.  Built from `04eed1b`: FORT370.xmit SHA256
`9db4fbe6558eafd0…`, 596,960 bytes; F77RT.xmit SHA256
`e509f2aef5386ec3…`, 615,440 bytes; F77RT.upd SHA256
`68cc98fa26555325…`, 631,360 bytes.  All 192 FCVS programs, 121
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- CEXP, CLOG, CSIN, CCOS and their COMPLEX*16 forms, and a zero base
  to an INTEGER power not positive, give FORTLIB's messages
  (IHC246I-247I, IHC271I-275I, IHC281I-285I) and its fixups, tested in
  its order and at its limits as it tests them, a little off the ones
  its messages give (CSIN's pi*2**18 is 823296.0).  They said nothing
  and returned whatever the arithmetic gave.
- The REAL and DOUBLE PRECISION functions' limits are FORTLIB's as it
  tests them too: EXP(174.673) had a message H does not give, and DSIN
  took arguments up to 1.7E8 below pi*2**50 that H refuses.  DSIN's
  fixup is FORTLIB's SQRT(2)/2, 11 units above the nearest.
- EXP was the largest number from 174.6, SINH and COSH from 174.0, and
  ** the same: EXP(174.65) was 2% high, SINH(174.5) 2.4 times too
  large, and CSIN((1.0,174.673)) twice its value.  They are exact to
  where they overflow.
- CABS, CSQRT and CLOG of a COMPLEX part past 1E38 overflowed on the
  way: CSQRT((-1.0E75,1.0E75)) was wrong in both parts.
- F77CLG: one job may run it for several programs.  A program's
  nonzero return code (STOP 1, a runtime error) skipped every later
  program in the job, and a failed compile left its assembler text for
  the next program's ASM step.  Each step now tests and reads its own
  invocation's.  The FCVS JCL zip is regenerated for it.
- List-directed DOUBLE PRECISION output prints 18 digits, not 17, so
  that READ gives back the same bits: 17 left a quarter of HFP's long
  values a unit off.  The field is still 25 columns.
- A DOUBLE PRECISION number below 1E-77 written with 17 digits read,
  and compiled as a constant, as zero; and a number just under the
  smallest, 16**-65, as zero, where the smallest is the nearest.
- -2147483648 / -1 in a constant expression: FORT370 ended S0C9
  compiling it on MVS.  It folds to -2147483648, as H's does.
- DO I = 2147483640, 2147483647 never ended: the loop's BXLE wrapped
  past the limit.  With its bounds known, it runs its 8 trips; with
  them unknown, it is H's, which loops the same way.
- The survey found the rest as it should be: list-directed and
  internal output correctly rounded, and integer overflow the
  machine's, as H's (INTEGER*2 apart: H keeps a value in its register
  past the store, 32767+1 being 32768 there; here it is -32768).

## 2026-10-24

Tagged `v2026.10.24`: INCLUDE (issue #8); the COMPLEX and COMPLEX*16
intrinsics as actual arguments, and FORTRAN IV's EXTERNAL naming a
library function (issue #12); COMPLEX*16's functions within a unit or
two (issue #20, its COMPLEX*16 part); and the bit functions at a
shift of 32.  Built from `1515694`: FORT370.xmit SHA256
`de72a9febc41adc6…`, 596,960 bytes; F77RT.xmit SHA256
`9fdff80d524e26c7…`, 604,320 bytes; F77RT.upd SHA256
`136ed2f335907424…`, 620,320 bytes.  All 192 FCVS programs, 118
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- INCLUDE 'name', INCLUDE (name) or INCLUDE name (MIL-STD-1753), alone
  on its line, copies the text it names in its place: on MVS the
  member NAME of the PDS on the compile step's SYSLIB, its directory
  and extension dropped (INCLUDE 'common.inc' is member COMMON); on a
  host the file beside the source.  An included text may include
  another.  A message names the included text and its own line.
  F77CLG has no SYSLIB: add //FORT.SYSLIB DD for it.
- CSQRT, CEXP, CLOG, CSIN, CCOS and CONJG, and CDSQRT, CDEXP, CDLOG,
  CDSIN, CDCOS, DCONJG, CDABS and DIMAG, named in INTRINSIC, can be
  passed as arguments; none of the COMPLEX-valued ones could.  A
  REAL function passed (SQRT, SIN, ...) gives the bits a direct call
  gives: it could differ in the last one.
- EXTERNAL SQRT (SIN, CSQRT, ...) with no SQRT in the source is the
  library's SQRT, passed or called, as in FORTRAN H; EXTERNAL CSQRT
  was an unresolved external, and EXTERNAL SQRT passed a function
  that took its argument by value.
- COMPLEX*16's functions, against the exact values at the 46
  arguments of tests/s370/zmath.f FORTLIB takes, in units of the
  result's magnitude: CDABS 0.5 (was 10.9; FORTLIB 2.1), CDSQRT 0.7
  (6.0; 1.5), CDLOG 0.6 (2125 near the unit circle; 2125), CDEXP 1.7
  (1.7; 25), CDCOS 1.8 (5.3; 10,281), CDSIN 2.2 (6.7; 4.6 million).
- ISHFT by 32 either way, IBITS of length 0 and MVBITS of length 0,
  where the compiler could see the count, were folded as if a shift of
  32 were none: ISHFT(K, -32) was K.  At run time they were right.
- bench/inline-check.py (issue #16) checks that every program prints
  the same with the compiler's inlining and without it; on TK5 the 48
  whose code inlining changes all do.

## 2026-10-23.2

Tagged `v2026.10.23.2`: DEFINE FILE and FORTRAN IV's direct access
(issue #5), PUNCH (issue #6), and a subprogram with an ENTRY point
finding its FORMATs.  Built from `e9e2735`: FORT370.xmit SHA256
`4dae192eda67238f…`, 597,120 bytes; F77RT.xmit SHA256
`993957afa8ce9c67…`, 581,040 bytes; F77RT.upd SHA256
`feccc0ad6e902770…`, 595,120 bytes.  All 192 FCVS programs, 114
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- DEFINE FILE a(m,r,f,v), with READ (a'n), WRITE (a'n) and FIND (a'n),
  as FORTRAN H has them: E, U and L files; v the record after the last
  one each statement reached (FIND: the one it names); a DEFINE FILE in
  effect in its whole unit, even one a GO TO goes round.  The first
  WRITE writes all m records, blanks.  A record number out of range
  (IHC232I) and a READ before the data set is written (IHC236I) skip
  the statement; a formatted record too long is cut (IHC212I,
  IHC231I), an input field past its end is blanks (IHC212I); an
  unformatted list longer than a record goes on into the next.  The
  messages are FORTLIB's, traceback and summary of errors included.
- PUNCH f, list writes unit 7, FT07F001.
- A subroutine or function with an ENTRY point: every READ or WRITE
  with a FORMAT label in it was refused when the ENTRY was compiled, "no
  FORMAT statement with that label", and an assigned GO TO lost its
  labels, because the ENTRY looked its parent's tables up under its own
  unit.  A DOUBLE PRECISION local a READ stores into could also lose the
  value read.

## 2026-10-23.1

Tagged `v2026.10.23.1`: MIL-STD-1753's bit functions and hexadecimal
and octal constants in DATA (issue #9), and FORTRAN H's Z editing
(issue #29).  Built from `1f1c3b6`: FORT370.xmit SHA256
`473093a74a1b83f1…`, 583,040 bytes; F77RT.xmit SHA256
`348101da6759ea14…`, 568,960 bytes; F77RT.upd SHA256
`467d2dd9b5921dda…`, 582,720 bytes.  All 192 FCVS programs, 112
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- IAND, IOR, IEOR, NOT, ISHFT, ISHFTC, IBITS, BTEST, IBSET and IBCLR,
  and the subroutine MVBITS, compiled in line on fullword INTEGERs, bit
  0 the rightmost.  A subprogram of the same name in the file, a dummy
  argument or EXTERNAL still takes the name, as for the other
  intrinsics.
- DATA takes Z'1F' and O'17', and H's Z1F.  As in H, the constant is
  right-justified in its item whatever the item's type, zeros on its
  left, and the leftmost digits of one too long are lost: DATA X
  /Z41100000/ is 1.0.  ZFF among DATA's values is a name only when a
  PARAMETER has it.
- Zw editing, which the runtime skipped as unknown, is H's: output is
  the item's bytes in hexadecimal, leading zeros kept, a field too
  narrow its rightmost digits (Z4 of 1.0 is 0000); input takes blanks
  as zeros and a minus sign as the sign bit (-0000001 is 80000001).
- A COMPLEX item under A editing is two REAL ones, 4 characters each,
  as under H: A, or an Aw wider than 4, wrote 8 bytes of each part, the
  last four X'00'.

## 2026-10-23

Tagged `v2026.10.23`: floating-point errors recovered and reported as
FORTLIB reports them (issue #17, and #26 with it), substrings and
records holding X'00' (issue #28), and INTEGER intrinsics passed as
arguments.  Built from `ff0a91e`: FORT370.xmit SHA256
`2e6b5b2f5bee595b…`, 582,720 bytes; F77RT.xmit SHA256
`34d1cc917cb1d0f6…`, 565,600 bytes; F77RT.upd SHA256
`850e76d307208ce8…`, 579,440 bytes.  All 192 FCVS programs, 110
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design, and none of
them reports an error to FORTLIB's monitor.

- Program interrupts are recovered as FORTLIB recovers them.  An
  overflow abended S0CC and a division by zero S0CF or S0C9; now each
  is IHC207I, IHC208I (underflow) or IHC209I, with FORTLIB's standard
  fixup -- the largest number, zero, the dividend (1/0 is 1) -- and the
  program carries on.  Five messages of each number are printed, the
  tenth error of a number ends the program after IHC900I with return
  code 16, and a program that had any ends with a SUMMARY OF ERRORS.
- A mathematical function's argument out of its domain gets FORTLIB's
  message (IHC241I-IHC269I) and its standard fixup, where it got a
  value and no word: SQRT(-4.0) is 2.0, ALOG(-1.0) 0.0, ARSIN(1.5)
  0.0, SIN(1.0E10) 0.7071068, (-2.0)**0.5 1.4142135, 0.0**0.0 and 0**0
  zero, TAN at a singularity the largest number.  Texts, conditions and
  fixups are FORTRAN H's, run side by side on TK5.  Each message is
  followed by a traceback, the routines back to the main program.
- The compiler calls DOUBLE PRECISION functions by their own names now
  (DSQRT, DSIN, ... DPOW), since FORTLIB reports their errors in their
  own words.  An object compiled by an earlier release calls SQRT for
  both and still gets its values; its errors are told as REAL's.
- A record holding X'00' -- a CHARACTER variable never assigned, whose
  storage was zero -- was cut there, written or read: LINE(61:70) =
  'abcdefghij' with LINE(1:60) unset printed a blank line.
- A substring whose constant bounds fall outside its string, C(0:9) of
  a CHARACTER*10 C, is a compile-time error (F77 5.7.1); it read the
  byte before C.
- ISIGN, IDIM and MOD passed as actual arguments read their second
  argument from storage location 0, and NINT and IDNINT lost the sign
  of a negative one.
- Where it still differs from FORTLIB: no ERRSET; an underflow inside
  EXP or ** is zero without IHC208I; the traceback names the main
  program F77MAIN.  docs/INSTALL-MVS.txt has the details.

## 2026-10-21.1

Tagged `v2026.10.21.1`: a CHARACTER argument of a statement function,
found by NPSOL, which René Ferland sent; and an internal file with no
format (issue #27).  Built from `eb68164`: FORT370.xmit SHA256
`ee3487be0f5d4890…`, 582,720 bytes; F77RT.xmit SHA256
`60711221f1764bf0…`, 520,000 bytes; F77RT.upd SHA256
`cd7d2a06caabd517…`, 531,120 bytes.  All 192 FCVS programs, 106
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K.  The
FCVS programs compile to the same assembler as in 2026-10-21, whose
runs passed 3346 tests and failed the 2 that fail by design.  The
runtime is unchanged; F77RT.xmit differs only in its date.

- A CHARACTER actual argument of a statement function is copied into
  its dummy, blank-padded or cut to the dummy's length (F77 15.4.2).
  The dummy got a byte of the actual's address instead, so NPSOL's
  option reader, testing each character with SOLID(STRING(I:I)), took
  a whole line for one word and refused every keyword.  A dummy of
  length (*) takes the actual as it is.
- A CHARACTER unit is an internal file, and an internal file needs a
  format (F77 12.2.5).  READ('(I5)') N, a format written where the
  unit goes, compiled as an unformatted read of an internal file and
  failed when it ran; the compiler now says what is wrong.
- INSTALL: after a divide check, H's standard fixup keeps the dividend
  (1/0 is 1), and a division whose quotient is never used is not
  compiled here, so it cannot abend; H compiles it (issue #26).

## 2026-10-21

Tagged `v2026.10.21`: an intrinsic's name passed as an argument, found
by NPSOL, which René Ferland sent; and three run-time fixes found by
the SLOW-32 port of the front end.  Built from `300e9ef`: FORT370.xmit
SHA256 `132d9191d5267370…`, 582,640 bytes; F77RT.xmit SHA256
`c99e8fb0b81a8d31…`, 520,000 bytes; F77RT.upd SHA256
`cd7d2a06caabd517…`, 531,120 bytes.  All 192 FCVS programs, 105
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- A name that is an intrinsic's, passed bare as an argument, is a
  variable unless an INTRINSIC statement names it (F77 8.8, 15.10).
  It was taken for the intrinsic, and the call refused when that
  intrinsic cannot be passed: NPSOL's LSADDS passes IFIX, an INTEGER,
  to LSADD.  Compiled with an earlier release, assigning the variable
  before the call gets past it.
- NAMELIST: an INTEGER*2 or LOGICAL*1 item is read and written at its
  own width.  It was taken as a fullword, so an INTEGER*2 array ran
  into what followed it, and a LOGICAL*1 READ clobbered the next three
  bytes.  The scan for &END or $END no longer looks one byte past the
  record.
- A format given as a CHARACTER variable, array or expression ends at
  its length.  It was read to the first zero byte, so a format missing
  its ) could run on into the storage after it and come out valid.  An
  array named whole is all its elements (F77 13.1.1); a dummy array,
  whose declared extents may not be its size -- F(*), F(1) -- is read
  to its ), as H reads it.  The runtime gains an entry, F77FMTLM; the
  others are unchanged, so objects compiled by an earlier release link
  and run with this F77RT.

## 2026-10-20.2

Tagged `v2026.10.20.2`: INTEGER*2 and LOGICAL*1 (issue #10), found by
MINOS 4.0 on a problem René Ferland sent, after Jong-Shi Pang.  Built
from `a6bcad5`: FORT370.xmit SHA256 `ee8fe4347ca19051…`, 582,560
bytes; F77RT.xmit SHA256 `f6069644076841d3…`, 516,320 bytes; F77RT.upd
SHA256 `18f0cccf1f3bf638…`, 527,520 bytes.  All 192 FCVS programs, 102
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- INTEGER*2 is a halfword and LOGICAL*1 a byte, as in FORTRAN H; they
  were accepted and given a fullword.  MINOS keeps its INTEGER*2
  arrays in its REAL*8 work array, four to a word; at four bytes the
  row numbers ran into the matrix, and the first element, 1.0, read as
  the row number 1 -- a pivot of 5.1E-85, and an error exit.  Now they
  take 2 bytes and 1 in arrays, COMMON, EQUIVALENCE, DATA and
  unformatted records; COMMON is not padded after them, as in H.  A
  value stored in an INTEGER*2, by assignment or READ, keeps its low
  16 bits, sign extended (40000 is -25536, as H has it); A editing
  moves its 2 bytes.  In expressions they are fullwords, as H
  computes them.  MINOS as written (NWORDH = 4) solves the problem as
  OS/390 does: 116 iterations, objective 1.1446656411256E+01.
- A FUNCTION's length may follow its name: INTEGER FUNCTION F*2(I), as
  H writes it, and CHARACTER FUNCTION C*3(I), standard F77, which was
  refused.  INTEGER*2 FUNCTION F(I) and IMPLICIT INTEGER*2 work too.

## 2026-10-20.1

Tagged `v2026.10.20.1`: formats given at run time (issue #25).  Built
from `767b165`: FORT370.xmit SHA256 `ef25b1a0df4b9166…`, 582,160
bytes; F77RT.xmit SHA256 `3c51870a7a4d1352…`, 515,040 bytes; F77RT.upd
SHA256 `08bb21ebeb9054fe…`, 526,240 bytes.  All 192 FCVS programs, 101
tests, the 600K source and the 85-deep nesting test compile on the
guest to the host's assembler, byte for byte, in REGION=6144K; the
FCVS runs 3346 tests passed and the 2 failed by design.

- Blanks in a format held in a CHARACTER variable, array or
  expression are not significant outside its quoted strings and nH
  text, as in a FORMAT statement: `( 3I 2)` is `(3I2)`.  A blank
  stopped a width or a count, and a format written at run time,
  `WRITE (FMT, '(''('',I2,''I'',I2,'')'')') N, W`, printed something
  else.
- Such a format is checked when the statement uses it, as the compiler
  checks a FORMAT statement.  One certainly wrong ends the program with
  a message naming it (`f77: FORMAT: H needs its count, nH`, `in:
  (HI,MOM)`), or gives a READ with ERR= or IOSTAT= its error; before,
  the runtime skipped what it did not know, and `(HI,MOM)` wrote
  150,000 empty records.  A format with no data edit descriptor while
  items remain ends the program too.
- The compiler's check of a format that is one constant (#24) refused
  `'( 3I 2)'`; it skips blanks now, and says an H needs its count.

## 2026-10-20

Tagged `v2026.10.20`: NAMELIST (issue #4), asked for by fovea1959 with
its records no longer than the unit's.  Built from `62615a5`:
FORT370.xmit SHA256 `230a902d2c1bcccf…`, 582,160 bytes; F77RT.xmit
SHA256 `cdfb0f2337d6f08e…`, 505,280 bytes; F77RT.upd SHA256
`431354bbd4c56749…`, 516,560 bytes.  All 192 FCVS programs, 100 tests,
the 600K source and the 85-deep nesting test compile on the guest to
the host's assembler, byte for byte, in REGION=6144K; the FCVS runs
3346 tests passed and the 2 failed by design.

- NAMELIST, as FORTRAN H has it: NAMELIST /GROUP/ A, B, C, then
  READ (u, GROUP) and WRITE (u, GROUP), or NML=GROUP.  WRITE writes
  H's records, measured on TK5: &GROUP, NAME=value,... and &END, each
  record beginning with a blank, the fields H's widths, a value never
  split across records.  H fills 132 columns; here a record is as long
  as the unit's DD says (LRECL, less 4 for RECFM=V, 133 when nothing
  says), so a group written to an FB/80 data set is card images, and
  FORTRAN H reads them back.  An exponent is written E+10 where H
  writes E 10.
- NAMELIST READ takes &GROUP or $GROUP, up to &END, $END or /;
  NAME=, NAME(i,j)=, repeat counts (2*7.25) and values left empty;
  H's own records, its blank for an exponent's + sign among them;
  other groups' data before the one read are skipped.  END=, ERR= and
  IOSTAT= work as for any READ.  A CHARACTER item, which H has not, is
  written and read as 'text'.  An item may be a dummy argument or an
  adjustable array; an assumed-size array's last dimension counts as 1.
- bench/clg-test.py gives each GO step an FB/80 unit, FT31F001.

## 2026-10-19.1

Tagged `v2026.10.19.1`: what MINOS 4.0 found, Murtagh and Saunders's
optimizer of 1981, some 9,700 lines, sent by René Ferland.  Its test
problem now runs on TK5 as on OS/390, line for line, given the EPS of
the OS/390 run.  Built from `610bddb`: FORT370.xmit
SHA256 `f7dd78d1a9fed621…`, 568,000 bytes; F77RT.xmit SHA256
`8485e2143446dd1d…`, 478,640 bytes; F77RT.upd SHA256
`85f62584e9e80829…`, 490,160 bytes.  All 192 FCVS programs, 97 tests,
the 600K source and the 85-deep nesting test compile on the guest to
the host's assembler, byte for byte, in REGION=6144K; the FCVS runs
3346 tests passed and the 2 failed by design.

- `X**N` with a negative INTEGER exponent no longer overflows on the
  way to a number it can hold: `16.0**(-65)`, the smallest HFP number,
  abended S0CC computing 16.0**65.  Such a power is now (1/X)**-N;
  any other is computed as before, bit for bit what FORTRAN H's
  library gives.  A last squaring that no bit of the exponent used is
  gone too: it made 16.0**62 overflow.  (H overflows on
  16.0**(-65) as well, and its library goes on with 16**(-63).)
- A subprogram may have a name the C library inside the runtime uses.
  MINOS has a SUBROUTINE FOPEN; it took the place of libc370's fopen,
  and the program ended before its first statement.  F77RT's 67 such
  names now begin with #, which no Fortran name has.  SQRT, SIN, EXIT
  and the rest of what FORTRAN H's library also has keep their names,
  and a subprogram of the same name replaces them, as under H.
- A unit whose data needs a second base register lost a value in a
  loop: the register allocator runs twice for such a unit, and the
  second time a compare fused into its branch no longer kept its
  operands live around the loop.  A value loaded before the loop and
  read only by that compare shared its storage with the loop's
  temporaries.  MINOS read two of its five specifications.
- Zero under a scale factor, `1PE10.2`, is written `0.00E+00`, as
  IBM's library writes it, not `0.00E-01`.

## 2026-10-19

Tagged `v2026.10.19`: the runtime library as a TRANSMIT file, F77CLG's
unit 5, and FORMATs checked; three issues users opened.  Built from
`5dbb3ab`: FORT370.xmit SHA256 `4c2c50c6f3f1b532…`, 568,000 bytes;
F77RT.xmit, new, SHA256 `a38af62b26081bed…`, 476,400 bytes; F77RT.upd,
the same runtime with a new date, SHA256 `a3251adbe8684290…`, 487,920
bytes.  All 192 FCVS programs, 93 tests, the 600K source, the 85-deep
nesting test, a unit at each size limit, ANCORR, AIDAFC and the pi
spigot compile on the guest to the host's assembler, byte for byte, in
REGION=6144K.

- F77RT.xmit is the runtime library as a TSO TRANSMIT file, RECEIVEd as
  FORT370.xmit is, so the library needs no job of its own (#22).
  F77RT.upd, the same library as IEBUPDTE input, stays for a system
  without RECEIVE.  xmit370 makes TRANSMIT files of text libraries, and
  F77RT's members are object decks reached by 137 aliases, so
  bench/xmitpds.py writes it; for text libraries it writes the very
  bytes xmit370 does (bench/xmitpds-check.py).
- F77CLG's GO step has FT05F001 DD DDNAME=SYSIN, as IBM's FORTHCLG
  does: a program's input for unit 5 is //GO.SYSIN DD * after the EXEC
  (#23).  Without one, unit 5 is at its end at once, as it was.
- A FORMAT statement, and a format that is one character constant, is
  checked when it is compiled (#24).  An nH that runs past the end of
  the format, a count with no descriptor after it (5H1234567 is 5H12345
  and then 67), a letter that is no edit descriptor, a width left out
  and parentheses that do not pair are refused, as FORTRAN H refuses
  them.  What follows the last ) is ignored, as F77 says, and a comma
  left out between two items is taken, as IBM's compilers took it.

## 2026-10-18

Tagged `v2026.10.18`: one fix, from a user's program.  Built from
`e3d2d11`: FORT370.xmit SHA256 `8c12dbd8efb99727…`, 567,760 bytes;
F77RT.upd, the same runtime with a new date, SHA256
`88fe850cf7eb3d74…`, 487,920 bytes.  All 192 FCVS programs, 93 tests,
the 600K source, the 85-deep nesting test, a unit at each size limit,
ANCORR, AIDAFC and the pi spigot compile on the guest to the host's
assembler, byte for byte, in REGION=6144K.

- A FORMAT made mostly of apostrophes stopped the compile with
  "assembler statement past column 71".  A string constant goes into
  DC statements 40 characters at a time, and the 40 counted the
  string's own characters, though an apostrophe or ampersand is written
  twice; they are counted as written now.  The object code of every
  program is what it was.  (Marco Verpelli's SHALLIT, which writes a
  format with a FORMAT.)
- A unit with PARAMETERs, then a main program calling a subroutine that
  assigns its dummy, was refused with "cannot assign to a PARAMETER"
  in releases before 2026-10-16.4, which fixed it among the values read
  before they were set.  slow-32 found it was a live failure, and its
  test is in the suite now (tests/f77/bindold1.f).

## 2026-10-16.4

Tagged `v2026.10.16.4`: the runtime is a library a program takes only
what it calls from, programs and the compiler need much less storage,
and both are built with mvslovers' current cc370 1.6.3 and libc370
2.16.0.  Built from `89403cd`: FORT370.xmit SHA256 `d4d9e6a5b5a29924…`,
567,760 bytes; F77RT.upd SHA256 `4fde8627c8462a3c…`, 487,920 bytes.
All 192 FCVS programs, 91 tests, the 600K source, the 85-deep nesting
test, a unit at each size limit, ANCORR, AIDAFC and the pi spigot
compile on the guest to the host's assembler, byte for byte, in
REGION=6144K; the FCVS compiled, assembled, linked from the new
library and run on the guest passes as before (3,346 tests, and
FM923's two expected failures).

**Your JCL changes.** F77RT is no longer an object deck to concatenate
to SYSLIN.  It is a PDS made by IEBUPDTE from F77RT.upd (INSTALL.txt,
section 2), and a link names it as SYSLIB:

    //LKED     EXEC PGM=IEWL,PARM='MAP,LET,LIST'
    //SYSLIN   DD DSN=&&OBJ,DISP=(OLD,DELETE)
    //SYSLIB   DD DSN=your.FORT370.F77RT,DISP=SHR

NCAL comes out of the PARM, and nothing else is needed: no ENTRY
statement, and for the loader, `PGM=LOADER,PARM='SIZE=1024K'` with the
same SYSLIB and no EP=.  jcl/F77CLG.jcl and the FCVS decks are changed
to match.  Programs compiled by an earlier FORT370 need recompiling.

- The runtime as an autocall library (#1).  The linkage editor and
  the loader take from F77RT only what a program calls: a program that
  prints is 133K, one that also takes a SQRT 154K, where every program
  was 187K or more.  f77math comes only with the mathematical
  functions, the record I/O only with unformatted or direct access.
  A compiled main program carries its entry point, F77@GO, which goes
  on to libc370's startup.
- Storage for running a program: an empty one took 412K, 164K of it
  libc370's startup opening SYSPRINT, SYSTERM and SYSIN with 32K
  buffers each, used or not (#2).  libc370 2.16.0 opens them when first
  used; with the library, FCVS's GO steps take 208K-340K, median 220K.
- The compiler's front end and back end share the storage of their
  per-unit tables: a small compile's step is 4,288K, was 5,684K, and
  the largest units tested need 6,144K, were 7,168K.  On the way five
  values read before they were set were found and fixed, which had
  made a unit's code depend on the units compiled before it.
- Built with cc370 1.6.3 and libc370 2.16.0, from the September builds:
  the FCVS's 192 compiles take 241 CPU seconds on TK5, where release
  2026-10-13.2's took 1,081.
- The inliner no longer splices a subprogram that may read a local
  before setting it, counting on the value from its last call, as
  FORTRAN H allows (#15).

## 2026-10-16.3

Tagged `v2026.10.16.3`: four mistakes that compiled without a word now
refused, and constant expressions computed.  Built from `ef5b843`:
FORT370.xmit SHA256 `f4dfde88a08d234a…`, 539,440 bytes; F77RT.obj
unchanged, SHA256 `315a8cf953377cd9…`, 422,480 bytes.  All 192 FCVS
programs, 91 tests, the 600K source, the 85-deep nesting test, a unit at
each size limit, ANCORR, AIDAFC and Doug Wegscheid's pi spigot compile
on the guest to the host's assembler, byte for byte, in REGION=7168K;
the FCVS programs' assembler is what it was, which passed on MVS.  The
known gaps and the work not yet started are issues on GitHub now.

- Complex arithmetic in a PARAMETER or DATA constant took the real
  parts alone: (1.0,2.0)*(3.0,4.0) was (3.0,4.0), not (-5.0,10.0)
  (#11).  ** was missing from constant expressions altogether --
  PARAMETER (N = 2**10) was refused -- and works now, with an INTEGER
  power as F77 allows, in array bounds too.
- COMPLEX*16 D1 and REAL*8 E1 were refused: squeezed, 16D1 and 8E1
  looked like numbers.
- Refused now, where they compiled silently: a labelled DO that its
  label never closes (#14); two subprograms, or a subprogram and an
  ENTRY, of one name, and on MVS two names that are one external name
  in eight characters (#13); a function whose type in a caller is not
  its type where it is defined (#21).
- A floating constant the compiler computed, such as a PARAMETER
  expression's value, could come out a few units off on MVS, since it
  went through MVS's inexact printf; it is exact now, as on a host.
- INSTALL.txt: running a program with the loader, PGM=LOADER, and the
  SIZE it needs (Ed Liss met IEW1194 without it).

## 2026-10-16.2

Tagged `v2026.10.16.2`: format reversion and the empty record, two
silent output and input bugs.  Built from `39a90b5`: FORT370.xmit SHA256
`4986b8ca24d85bce…`, 525,680 bytes (the compiler is 2026-10-16.1's;
only its date stamp changed); F77RT.obj SHA256 `315a8cf953377cd9…`,
422,480 bytes.  The FCVS on MVS passes as before (3346 tests, and
FM923's two by design), and the new tests below.

- When a format ran out before the list and started over, the second
  restart read on past the format's end, on MVS: WRITE (6,'(1X,I3)')
  with five items printed two lines and lost three, and READ with
  '(A)' and three items left the third blank -- silently, in every
  release.  Run again any program that writes or reads more items
  than its format holds.  (The shared runtime set the restart at the
  format's outer parenthesis; on a host a NUL after the format hid
  it.)
- An empty record -- a slash at the end of a format, two slashes,
  FORMAT(/) -- was not written at all: a printed blank line vanished,
  as Marco Verpelli found, and a file lost the record.  It is a blank
  record now, as IBM's compilers write it.

## 2026-10-16.1

Tagged `v2026.10.16.1`: END DO and DO WHILE; whole-array I/O of an
adjustable array.  Built from `356c477`: FORT370.xmit SHA256
`85c0a714f8b35a69…`, 525,680 bytes; F77RT.obj unchanged, SHA256
`594bddcda2e8d8cf…`, 422,160 bytes.  All 192 FCVS programs, 88 tests,
the 600K source, the 85-deep nesting test, a unit at each size limit,
ANCORR, AIDAFC and Doug Wegscheid's pi spigot compile on the guest to
the host's assembler, byte for byte, in REGION=7168K; the FCVS
programs' assembler is what it was, which passed on MVS.

- END DO and DO WHILE, as Marco Verpelli suggested: from MIL-STD-1753
  (1978), END DO as a labelled DO's terminal statement and DO WHILE
  (e), labelled or not; and, as VAX FORTRAN and later Fortran 90 have
  it, a DO without a label, ended by END DO.  A unit that ends with a DO
  waiting for its END DO, or a block IF without END IF, is refused
  now; before, it compiled without a word.
- An adjustable array written or read whole -- REAL A(M,N) and then
  WRITE (6,100) A -- was refused ("whole-array I/O needs constant
  extents").  F77 allows it, and it works now.

## 2026-10-16

Tagged `v2026.10.16`: the DOUBLE PRECISION functions correctly rounded
but for about one argument in a hundred; COMPLEX*16; COMPLEX division
in double precision.  Built from `ef404d9`: FORT370.xmit SHA256
`f0a55547e10c1da9…`, 525,360 bytes; F77RT.obj SHA256
`594bddcda2e8d8cf…`, 422,160 bytes.  All 192 FCVS programs, 86 tests,
the 600K source, the 85-deep nesting test, a unit at each size limit,
ANCORR, AIDAFC and Doug Wegscheid's pi spigot compile on the guest to
the host's assembler, byte for byte, in REGION=7168K; the FCVS on MVS
passes as before.

- DEXP, DLOG, DLOG10, DATAN, DATAN2, DASIN, DACOS, DSINH, DCOSH, DTANH,
  DTAN and D**D are within 0.7 of a unit in the last place, where they
  were 3 to 700 units off (DTAN 12); FORTLIB's are within 1 or 2, D**D
  400.  Each ends in a sum of nearly exact terms added in extended
  precision and rounded once.  They cost more than before (DEXP 0.43
  seconds for 200,000 calls, 0.28 before, DTAN 0.99), and FORTLIB's
  assembler routines a fifth to a tenth of either.
- COMPLEX division was done in single precision and could be 21 units
  off (FORTLIB's 12); it is within a unit now.
- COMPLEX*16 and DOUBLE COMPLEX, IBM's: FORTRAN H's rules (a constant
  with a D part is COMPLEX*16, and so is COMPLEX with DOUBLE
  PRECISION) and its DCMPLX, DCONJG, CDABS, CDSQRT, CDEXP, CDLOG, CDSIN
  and CDCOS, with DIMAG, DREAL and the generic names.  COMPLEX*16 was
  accepted before and compiled as COMPLEX, without a word.
- REAL*8 FUNCTION F(X) was refused ("more than one main program"), and
  so were REAL*8 H and CHARACTER*8 HUE (a length before a name that
  begins with H was read as a Hollerith count; found in SLOW-32).
- A program's runtime is about 20K larger, 412K without arrays.

## 2026-10-15.2

Tagged `v2026.10.15.2`: floating point surveyed against the exact
values, and repaired where it was behind FORTRAN H; an inlining bug.
Built from `d993697`: FORT370.xmit SHA256 `8263c1803849642b…`, 524,800
bytes; F77RT.obj SHA256 `3c83408fc8844741…`, 399,120 bytes.  All 192
FCVS programs, 82 tests, the 600K source, the 85-deep nesting test and
a unit at each size limit compile on the guest to the host's assembler,
byte for byte, in REGION=7168K; the FCVS on MVS passes as before.

- A small subroutine inlined in a DO loop could have its work hoisted
  out of the loop, and every call then had the first call's answer,
  silently: when the loop's variable was passed to it and also to a
  call in the loop that was not inlined.  Found by the survey, whose
  generator returned one value 300 times.
- DSQRT is correctly rounded, as FORTLIB's is; it was up to 10 units
  in the last place off.
- SIN, COS and TAN of a huge argument (SIN(1E20), DSIN(1D20), CEXP of
  a huge imaginary part) abended with S0CC; any argument is now
  reduced exactly, by the bits of 2/pi.  ATAN2 and ** no longer
  overflow on a huge quotient or exponent.
- A constant in the source and the same number read by READ are now
  the same value, both rounded to the nearest; constants were
  truncated, as H's are, and a REAL READ rounded, so 0.1 read from a
  card was not the program's 0.1.  A REAL constant can now be one unit
  above H's.
- IBM's ARSIN, ARCOS, DARSIN and DARCOS are the intrinsics ASIN and
  ACOS, not externals.
- docs/INSTALL-MVS.txt has the survey: constants, output, arithmetic,
  the functions against FORTLIB's (DOUBLE PRECISION DEXP, DLOG10,
  DATAN, DASIN, DACOS, DATAN2 and the hyperbolics are still behind
  it), large arguments, and what an error does in each.

## 2026-10-15.1

Tagged `v2026.10.15.1`: a program needs 320K less storage to run.
Built from `68bb637`: FORT370.xmit SHA256 `65ee82b998c7c673…`, 524,720
bytes (the compiler is 2026-10-15's; only its date stamp changed);
F77RT.obj SHA256 `b9166ff3028371c8…`, 389,920 bytes.  All 192 FCVS
programs, 80 tests, the 600K source, the 85-deep nesting test, a unit at
each size limit, ANCORR, AIDAFC and Doug Wegscheid's pi spigot compile
on the guest to the host's assembler, byte for byte, in REGION=7168K;
the FCVS on MVS passes as before.

- A program's GO step took 712K before its first array (FORTRAN H's
  takes 28K), as Doug Wegscheid's measurements showed.  The C stack
  libc370's startup allocates is now 64K, not 256K: only the runtime
  runs on it, and the deepest any FCVS program reached was 9.3K.  The
  runtime's two 64K buffers, for unformatted and direct access records
  and for concatenation, are allocated by the first statement that
  needs one.  A program with no arrays now runs in 392K; its load
  module is 156K, not 283K.

## 2026-10-15

Tagged `v2026.10.15`: an inlined subprogram is typed by its own rules.
Built from `549c6b1`: FORT370.xmit SHA256 `02461119cf3b5a56…`, 524,720
bytes; F77RT.obj SHA256 `939fe019e61d8244…`, 576,400 bytes (the runtime
is 2026-10-14.2's; only its date stamp changed).  All 192 FCVS
programs, 80 tests, the 600K source, the 85-deep nesting test, a unit at
each size limit, ANCORR, AIDAFC and Doug Wegscheid's pi spigot compile
on the guest to the host's assembler, byte for byte, in REGION=7168K.

- A short subprogram that the front end inlines took its caller's
  IMPLICIT: a caller's IMPLICIT NONE refused the callee's own names,
  the message naming the callee's header (Marco Verpelli's INTEGER
  FUNCTION SUCC), and a caller's IMPLICIT INTEGER (A-Z) made the
  callee's REAL variables INTEGER, without a word
  (`tests/s370/implinl.f`).
- An error later in a statement whose CALL was inlined names the
  statement's line, not the callee's last (found first in slow32-public's
  copy of the front end).
- The compiler's environment switches are copied when first read: a
  libc may return every answer in one buffer.
- `tests/s370/cmpscr.f` uses stand-in text for the two prompts it had
  copied from a contributor's program.

## 2026-10-14.3

Tagged `v2026.10.14.3`: FORT370 about nine times faster on MVS.  René
Ferland's ADDAD/AIDAFC ran out of his 10-minute limit compiling; on our
TK5 it took 3:05 of CPU, and ANCORR 2:20.  Nine tenths of that was
libc370's getenv, which the compiler called for its debugging switches
once per interference edge and per instruction; it now asks once per
name, and AIDAFC compiles in 0:21.  The assembler it writes is the same,
byte for byte.  Built from `fc71850`: FORT370.xmit SHA256
`c432a976e9f206ba…`, 524,640 bytes; F77RT.obj unchanged (SHA256
`b325ab26ed95f390…`, 576,400 bytes, the same bytes as 2026-10-14.2's).
All 192 FCVS programs, 79 tests, the 600K source, the 85-deep nesting
test, a unit at each size limit, ANCORR, AIDAFC and Doug Wegscheid's pi
spigot compile on the guest to the host's assembler, byte for byte, in
REGION=7168K.

## 2026-10-14.2

Tagged `v2026.10.14.2`: what René Ferland's ADDAD/ANCORR found when it
ran with his own JCL and data -- four wrong-code bugs, three runtime
gaps and IBM's static locals.  ANCORR now runs on TK5 from his OS/390
JCL unchanged, and of about 1,830 numbers in its listing 1,808 are his
OS/390 run's and 18 differ by 1 or 2 in the last digit.  Built from
`be9c4d0`: FORT370.xmit SHA256 `0ec8e1f5f3c01472…`, 524,640 bytes;
F77RT.obj SHA256 `b325ab26ed95f390…`, 576,400 bytes.  All 192 FCVS
programs, 79 tests, the 600K source, the 85-deep nesting test, a unit
at each size limit, ANCORR and Doug Wegscheid's pi spigot compile on
the guest to the host's assembler, byte for byte, in REGION=7168K; the
FCVS on MVS passes as before (3,346 tests, the 2 FM923 failures by
design).

- A compare took its first operand from a scratch register that its
  storage operand then reloaded as a base: `IF (IFIN .GT. MEMOIR)
  RETURN` compared MEMOIR's address with its value
  (`tests/s370/cmpscr.f`).
- Phi simplification took the undefined value for "no value yet", so a
  variable set in a loop only sometimes became the loop index itself
  (`tests/s370/phiundef.f`).
- Registers that trade values on a loop's back edge lost one: a swap of
  FPR0 and FPR2 left both the same (`tests/s370/phiswap.f`).
- A dead block's ALLOCA was removed while a live block still stored
  through it.
- A subprogram's local variable keeps its value from one call to the
  next, as FORTRAN H's and VS FORTRAN's do, without SAVE: one whose
  value on entry can be used stays in its (static) frame slot.  ADDAD's
  monitor keeps its file table that way (`tests/s370/keepvar.f`).
- Units 0 to 99, as IBM numbers them: OPEN refused any above 31.  Unit
  0 is DD FT00F001 when the job has one, SYSTERM otherwise
  (`tests/s370/unit99.f`).
- A WRITE whose items run out inside a repeated descriptor (`15A1`)
  ends its record there; the literal that begins the next group was
  written (`tests/s370/fmtend.f`).

## 2026-10-14.1

Tagged `v2026.10.14.1`: two ENTRY bugs, from slow-32's copy of the front
end.  Built from `649a2f3`: FORT370.xmit SHA256 `37e6c6ba6450a245…`,
511,120 bytes; F77RT.obj SHA256 `7205793a0e8ce2ff…`, 570,400 bytes --
the same runtime as 2026-10-14, its END cards now dated with this
build (that release's carried 2026-10-13's date, a stale object the
Makefile did not rebuild when the clock changed; it does now).  All 192
FCVS programs, 73 tests, the 600K source, the 85-deep nesting test, a
unit at each size limit, René Ferland's ADDAD and Doug Wegscheid's pi
spigot compile on the guest to the host's assembler, byte for byte, in
REGION=7168K.

- An ENTRY is compiled from its parent's whole text.  It had been
  compiled from the parent's declarations and then from the ENTRY
  statement on, so a GO TO from after the ENTRY back into the text
  before it had no statement to reach, and a legal program was refused
  ("statement label 5 is referred to but never defined").
- A subprogram and its ENTRY points share one set of static storage
  (SAVE, DATA, EQUIVALENCE).  Each ENTRY had had its own: a SAVEd
  variable set through one entry was not the one the other read.
  `tests/s370/entry3.f` has both; of the FCVS, FM509, FM517 and FM719
  change, and pass on MVS as before.

## 2026-10-14

Tagged `v2026.10.14`: faster code, found by measuring a reader's real
program against FORTRAN H, and a compiler that no longer ignores what it
does not understand.  Built from `6843cec`: FORT370.xmit SHA256
`68aba44b541f8530…`, 511,040 bytes; F77RT.obj unchanged from
2026-10-13.3, SHA256 `1239f98ff9697452…`, 570,400 bytes.  All 192 FCVS
programs, 72 tests, the 600K source, the 85-deep nesting test, a unit
at each size limit, René Ferland's ADDAD and Doug Wegscheid's pi spigot
compile on the guest to the host's assembler, byte for byte, in
REGION=7168K.  Doug's spigot (`bench/results-spigot-2026-10-14.txt`)
runs in 0.754 of FORTRAN H's time at OPT=2, from 1.055.

- A local scalar in static storage (SAVE, or an initial value) outside
  COMMON that the unit never stores is read-only, and its load moves
  out of loops, as a scalar dummy's already did -- unless it is in an
  EQUIVALENCE or the unit has ENTRY points.  LEN in Doug Wegscheid's
  spigot (`INTEGER LEN/30000/`) was reloaded on every pass;
  `tests/s370/ldro.f` checks each way such a variable can still
  change in a loop.
- MOD(X,Y) and X/Y of the same two values share one divide: DR leaves
  the remainder and the quotient in R0:R1, and the second takes its
  half while nothing has written the pair since.  For it, CSE now takes
  two integer constants of one value as the same operand within a
  block, so the two copies of 2*I-1 in Doug Wegscheid's pi spigot are
  one value.  Its inner loop goes from 28 instructions to 22 (FORTRAN H
  OPT=2: 26, with two divides); `tests/s370/divrem.f`.
- Text a statement's parser leaves unread is an error, "unexpected text
  after the statement": a missing comma (`DIMENSION A(3) B(2)`) or a
  form the compiler does not take.  Ignored, it had been ignored without
  a word -- the type-statement initial values of 2026-10-13.3 were lost
  this way, with every name after them.  Handlers that stopped one token
  short of the end (GO TO, STOP, PAUSE, ASSIGN, PARAMETER, block IF,
  ELSE IF, BACKSPACE and ENDFILE with parentheses) now read to it; the
  FCVS and every test compile to the same assembler.
- `jcl/F77CLG.jcl` and `docs/INSTALL-MVS.txt` say what to do when the
  assembly step ends with RC 8: its SYSPRINT is DUMMY, so add
  `//ASM.SYSPRINT DD SYSOUT=*` to see IFOX00's messages (NOLIST would
  hide them too).  A reader saw only the return code.

## 2026-10-13.3

The day's fourth release, tagged `v2026.10.13.3`: fixes for the first
real programs readers sent.  Built from `707f7f2`: FORT370.xmit SHA256
`088f429cb4545e8b…`, 510,800 bytes; F77RT.obj SHA256
`1239f98ff9697452…`, 570,400 bytes (the runtime changes, for A editing
of numeric items).  All 192 FCVS programs, 70 tests, the 600K source,
the 85-deep nesting test, a unit at each size limit, René Ferland's
ADDAD and Doug Wegscheid's pi spigot compile on the guest to the host's
assembler, byte for byte, in REGION=7168K; ADDAD assembles and links
there, and the spigot prints pi to 100 digits as gfortran does.

- Three code generation bugs found by René Ferland's ADDAD program (a
  1985 correspondence-analysis library, 2,187 lines), which compiled but
  then failed in IFOX00 with RC 8:
  - a REAL stored storage to storage into an element of a dummy array
    (`X(I)=-E` with `-E` spilled) gave `MVC 0(2,5)(4),...`: MVC takes no
    index register.  The address is now formed first, `LA 14,0(2,5)`.
  - a DO loop whose index was spilled gave `LR 2,/` in its BXLE/BXH
    test; such a loop now tests with an add, a compare and a branch.
  - a REAL read before anything assigned it stopped the compile with
    "missing operand" when stored; it is now 0.0, as an integer is 0.
  as370 accepted both bad statements; IFOX00 did not.
  `tests/s370/mvcidx.f` and `tests/s370/bxspill.f` reproduce them.
- A statement label that is referred to (GO TO, DO, IF, END=) but that
  no statement carries is an error; it had compiled, falling through.
- Initial values in a type statement, IBM's extension (`INTEGER
  N/9000/, A(3)/1,2*7/`), are the same as DATA for the whole entity.
  They had been skipped without a word, and with them every name after
  them in the statement: the variables were undefined and an array
  declared later lost its dimension.  Found in Doug Wegscheid's
  program on H390-MVS; `tests/s370/typeinit.f`.
- A editing of INTEGER, REAL and DOUBLE PRECISION items: text kept in
  numeric variables, as FORTRAN 66 and IBM's compilers keep it
  (`INTEGER D/1H5/` written with `A1`).  Aw writes the item's first w
  bytes as they lie in storage, padding on the left when w is larger,
  and reads the same way as into CHARACTER.  The runtime had printed
  stars on output and stopped on input.  Doug Wegscheid's program
  prints its digits this way; `tests/s370/holtext.f`.  F77RT.obj
  changes with this release.
- An intrinsic function's name not followed by `(` is a variable of
  the unit (`INTEGER LEN`), and an array of that name is the array; the
  compiler had stopped with "intrinsic needs arguments".  Also from
  Doug's program; `tests/s370/intrvar.f`.
- A character or Hollerith constant continued from a line that ends
  short of column 72 keeps the blanks out to 72, as the card had.  The
  host compiler had joined the continuation right after the last
  character, so a file with trimmed lines compiled differently on the
  host than the same deck on MVS; the port sweep found it in ADDAD.
  `tests/s370/contstr.f` checks both kinds.
- An integer read before anything assigned it no longer stops the
  compiler with "s370: missing operand" when it is compared or tested
  (`IF (I) 1,2,3`, `IF (I.GT.0)`): it is undefined in FORTRAN, and is
  now 0, an ordinary value, as it already was when passed to a call.
  Old programs written for FORTRAN H do this often.  FCVS FM718 loads
  its undefined argument with `LA 0,0` where it had `SR 0,0`.
- `bench/fcvs-jcl.py` writes the NIST FCVS as MVS jobs, one per
  program: F77CLG as an instream procedure, the program's source and
  its data instream, and the scratch data sets the suite opens, so the
  whole suite compiles, links and runs on the guest with no host in the
  loop.  Asked for on H390-MVS by Doug Wegscheid, as workload.

## 2026-10-13.2

The day's third release, tagged `v2026.10.13.2`, for one bug found by
the first program a reader tried.  Built from `1655d63`: FORT370.xmit
SHA256 `cc0efa8ef0d3e105…`, 510,560 bytes; F77RT.obj unchanged,
SHA256 `a41062cd214f7998…`, 569,840 bytes.  All 192 FCVS programs, 63
tests, the 600K source, the 85-deep nesting test and a unit at each
size limit compile on the guest to the host's assembler, byte for byte,
in REGION=7168K.

- A main program after its subprograms is compiled.  The compiler had
  begun a main program only before the first subprogram, so one after
  them was taken for more of the last subprogram, past its END, and
  never compiled: the source compiled without a word and the job failed
  at link or run time.  A PROGRAM statement inside a subprogram (its
  END missing) and a second main program are now refused, each with
  its message.  Reported by Marco Verpelli on H390-MVS.

## 2026-10-13.1

The day's second release, tagged `v2026.10.13.1`.  Built from
`8bac2de`: FORT370.xmit SHA256 `4ff22c51662f95fd…`, 510,560 bytes;
F77RT.obj unchanged from 2026-10-13, SHA256 `a41062cd214f7998…`,
569,840 bytes.  All 192 FCVS programs, 62 tests, the 600K source, the
85-deep nesting test and a unit at each size limit compile on the guest
to the host's assembler, byte for byte, in REGION=7168K.  This release
is about how large a unit the compiler takes, measured against FORTRAN
H in `bench/results-limits-2026-10-13.txt`.

- Larger units: 4096 symbols and 4096 statement labels in a unit, from
  1024 and 512 (four times that on a host, where the labels had not
  grown with the other tables).  Symbols are found by hashing, not by
  scanning them all; an array's bounds live in a row of their own, so a
  scalar no longer carries 112 bytes of them; flags and types are bytes
  and halfwords.  The list of a unit's locals is sized by its
  instructions, which it can never outnumber: past 4096 locals it had
  been written beyond its end.  On MVS, 464K more storage (4.4MB with
  the code): every FCVS program and test compiles in REGION=7168K, from
  6656K, the heaviest being FM912, whose interference graph wants 1MB
  in one piece.  (The 2026-10-13 notes said 6144K, measured on eight
  programs; FM509, FM910 and FM912 needed 6656K.)  How
  large a unit fort370 and FORTRAN H each take is measured in
  `bench/results-limits-2026-10-13.txt`.
- A constant subscript, A(3) or the 2 of A(I,2), is part of the
  address's displacement: one instruction where it had been four (the
  constant, a shift, an add and the lower bound).  Units of
  straight-line array code compile to about 900 statements on MVS, from
  499, and the branches and labels a unit may hold are now bounded by
  its 1024 blocks: 508 logical IFs and 1017 labelled statements, more
  than FORTRAN H takes at OPT=2.  An address over an array's base is
  shared within a block, not across the unit, so it does not hold a
  register from its first use to its last.  71 FCVS programs compile
  differently, with 1.5% fewer statements of assembler among them (20
  grew, by at most 4%, where registers fell out differently); each
  still prints what it did on MVS, and the kernels print H's checksums.
- A small subroutine kept whole for the inliner no longer keeps the
  comment lines between its END and the next unit: the 600K test file,
  a block of comments after each of 200 subroutines, had held 750K of
  heap for them.
- An undefined value -- a variable read before anything assigned it,
  as FCVS FM718 does on a failure line -- is passed to a call as zero;
  the code generator had looked up a register for it before the start
  of its table.  The diagnostic messages say `f77:`.

## 2026-10-13

Built from `b85619e`: FORT370.xmit SHA256 `ce198b41447fe930…`, 510,320
bytes; F77RT.obj SHA256 `a41062cd214f7998…`, 569,840 bytes.  All 192
FCVS programs, 62 tests, a 600K source of 204 units and an expression
nested 85 deep compile on the guest to the host's assembler, byte for
byte, in REGION=8192K.  The language and the code it compiles to are
as on 2026-10-12; this release is about the compiler fitting MVS.

- `jcl/F77CLG.jcl`'s GO step asks for REGION=4096K.  It had none, and a
  job class's default region is too small for a program with large
  arrays: matmul (525K) ended at once with return code 12.
- The source is streamed: the compiler holds a statement, or a unit,
  and 32K of lookahead instead of the whole file, so a source file of
  any length compiles (it was refused past 256K), and FORT370 needs
  256K less (6.2MB with its code).  On MVS the first reading copies
  SYSIN to the work data set SYSUT1 for the second; `jcl/F77CLG.jcl`
  and `docs/INSTALL-MVS.txt` have the DD.  Without SYSUT1 the whole
  source is kept in storage, as before.  `tests/host/stream.sh`
  compiles a 600K file, the same through a 1K window.
- CI builds the SLOW-32 reference compiler too: the constants-from-text
  change had broken it, unseen.
- Less storage on MVS: FORT370's static storage and code are 3.9MB, from
  6.2MB.  The tables only one phase uses -- SSA construction's, the
  instruction selector's costs and rules, the interference graph's
  edges -- are allocated for that phase and freed after, so they no
  longer all sit in storage at once; the seven buffers of 8 to 33K that
  sat in stack frames (two of them in recursive ones) are on the heap or
  static; and libc370's stack is 128K, not 256K, with expressions limited
  to 90 levels of nesting (FCVS FM045 has 57), refused with a message
  past that.  And 34 per-instruction tables that hold an instruction
  index or no more -- sources, blocks, use counts, registers, list
  links, positions -- are halfwords (hir_ix), 560K less.  The largest
  FCVS units and the 600K test file compile in REGION=6144K; 8192K stays
  the recommendation.

## 2026-10-12

The first release.  Built from `887e804`: FORT370.xmit SHA256
`ef22abf9405d9423…`, 496,000 bytes; F77RT.obj SHA256
`378de5218fd62d7e…`, 569,840 bytes.  All 192 FCVS programs and 62
tests compile on the guest to the host's assembler, byte for byte.

- **The compiler.** The FORTRAN 77 front end and SSA optimizer of
  [slow32-public/fortran](https://github.com/brazilofmux/slow32-public/tree/main/fortran),
  which passes NIST's FCVS 2.1, over a new S/370 back end: BURS
  instruction selection with storage operands and index registers,
  iterated register coalescing with even/odd pairs for `BXLE`, a static
  area per unit, far branches past the code base's 4K, and IFOX00
  assembler out with standard OS linkage.  All 192 FCVS programs
  compile.
- **On MVS itself.** FORT370, the same C built with cc370, runs in
  REGION=8192K (its tables brought from 9.7MB to 6.4MB) and writes, byte
  for byte, what the host compiler writes; F77RT, the runtime as object
  decks, lets IFOX00 and IEWL on the guest make a running program
  (`docs/INSTALL-MVS.txt`, `jcl/F77CLG.jcl`).  SYSIN may be `DD *`.  On a
  host the tables have four times the room.
- **Measured against FORTRAN H.** Seven kernels (daxpy, ddot, matmul,
  three Livermore loops, LINPACK) print FORTRAN H's checksums to the
  digit and run at 0.89 to 1.00 of H's CPU time at OPT=2, H measured the
  same hour (`bench/results-s370-2026-10-12d.txt`).
- **The runtime.** fort370's own, in C for libc370 (`runtime/s370`):
  formatted, list-directed, unformatted and internal I/O; OPEN, CLOSE
  and INQUIRE in MVS terms (units are DD names `FTnnF001`); its own
  HFP-aware mathematical library; exact decimal conversion; direct
  access by BSAM and BDAM, as IBM's FORTRAN did it, and unformatted
  sequential files positioned by record count; LGE and its kin in
  ASCII's collating sequence, as the standard asks.
- **The FCVS on MVS 3.8j**, through that runtime: 192 programs, 3346
  tests passed, 2 failed, both expected: NIST deleted FM923's test CT022
  but left its two cards in FM923.DAT, so tests 22 and 23 read them, as
  they do under gfortran.  The files run as distributed, and what every
  program that is not a clean pass must print is pinned in
  `bench/fcvs-expected.txt` (`bench/results-fcvs-2026-10-12.txt`).
- **Host build and CI.** `make`, `make check-asm` (62 programs to their
  committed assembler, byte-identical on Linux, macOS and Windows) and
  `make test`; a date tag publishes the host binaries, and the MVS
  package is attached, built by `make mvs` with its clock pinned so that
  the SHA256s above reproduce.
