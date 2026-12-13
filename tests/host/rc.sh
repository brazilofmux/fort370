#!/bin/sh
# rc.sh -- the compiler's return code is the worst severity it reported,
# as IBM's compilers give it (#33): 0 a clean compile, 4 a warning (the
# source ends without an END), 8 an error, 12 a table of the compiler's
# too small for the unit (instructions, or call arguments), 16 no compile at all (no source).
cd "$(dirname "$0")/../.." || exit 2
F77=out/f77
[ -x out/f77.exe ] && F77=out/f77.exe
T=out/rc.tmp; mkdir -p $T
bad=0
rc() {    # file code
  "$F77" "$T/$1.f" "$T/$1.asm" 2>/dev/null
  r=$?
  if [ $r != $2 ]; then echo "rc: $1 gave $r; expected $2"; bad=$((bad+1)); fi
}
printf '      X = 1.0\n      END\n' > $T/clean.f
rc clean 0
printf '      X = 1.0\n      STOP\n' > $T/noend.f
rc noend 4
printf '      X = (1.0\n      END\n' > $T/syntax.f
rc syntax 8
printf '      X = (1.0\n' > $T/both.f
rc both 8
# a type statement after an executable one: refused, not half applied
printf '      SUBROUTINE S(Y)\n      A = Y\n      INTEGER A\n      Y = A\n      END\n' > $T/late.f
rc late 8
printf '      X = 1.0\n      DIMENSION B(2)\n      END\n' > $T/latedim.f
rc latedim 8
printf '      X = 1.0\n      EXTERNAL F\n      END\n' > $T/lateext.f
rc lateext 8
# a label on two statements
printf '      GO TO 10\n   10 X = 1.0\n   10 X = 2.0\n      END\n' > $T/twolab.f
rc twolab 8
# an integer constant past a fullword, which wrapped; -2147483648 is let be
printf '      I = 99999999999\n      END\n' > $T/bigint.f
rc bigint 8
printf '      I = -2147483648\n      END\n' > $T/minint.f
rc minint 0
# a DO as a logical IF's statement, which opened a loop in the IF's branch
printf '      IF (X .GT. 1.0) DO 10 I = 1, 2\n   10 CONTINUE\n      END\n' > $T/ifdo.f
rc ifdo 8
# a jump into a DO loop from before it (the back end failed, rc 16);
# FORTRAN IV's extended range, out of the loop and back, still compiles
printf '      GO TO 10\n      DO 20 I = 1, 5\n   10 X = 1.0\n   20 CONTINUE\n      END\n' > $T/into.f
rc into 8
printf '      DO 20 I = 1, 5\n      GO TO 30\n   10 X = 1.0\n   20 CONTINUE\n      STOP\n   30 Y = 2.0\n      GO TO 10\n      END\n' > $T/extrange.f
rc extrange 0
python3 bench/limits.py straight 12000 > $T/big.f
rc big 12
python3 bench/limits.py calls 600 > $T/calls.f
rc calls 12
rc nosuch 16
rm -rf $T
[ $bad = 0 ] && echo "rc: a clean compile 0, a warning 4, an error 8, a table too small 12, no source 16"
[ $bad = 0 ]
