C An error in a READ or WRITE goes to its ERR=, and IOSTAT= has it,
C wherever in the statement it comes: a field that is no number, a
C unit with no DD, a record too short or too long, a bad format.  The
C item in error keeps its value.
      INTEGER I, J, IOS, IA(3)
      REAL X
      DOUBLE PRECISION D
      LOGICAL L
      COMPLEX C
      CHARACTER*8 S, F
      CHARACTER*4 W
      NAMELIST /GRP/ I
      I = -9
      J = -9
      IOS = -7
      S = '   12X45'
      READ (S,'(I3,I5)',IOSTAT=IOS) I, J
      WRITE (6,900) 'INT ', IOS, I, J
      X = -9.0
      S = '1.2.3'
      READ (S,'(F8.0)',ERR=10) X
      WRITE (6,901) 'REAL GO ', X
      GO TO 11
   10 WRITE (6,901) 'REAL ERR', X
   11 D = -9.0D0
      S = '1.5D0W'
      READ (S,'(D8.0)',IOSTAT=IOS,ERR=12) D
      WRITE (6,*) 'WRONG WAY'
   12 WRITE (6,902) 'DBLE', IOS, D
      L = .TRUE.
      S = 'XY'
      READ (S,'(L4)',IOSTAT=IOS) L
      WRITE (6,903) 'LOG ', IOS, L
      S = '12G4'
      READ (S,'(Z4)',IOSTAT=IOS) I
      WRITE (6,900) 'HEX ', IOS, I
      C = (-9.0,-9.0)
      S = '1.0 2.0Z'
      READ (S,'(2F4.0)',IOSTAT=IOS) C
      WRITE (6,904) 'CPLX', IOS, C
C good fields are not errors
      S = ' 1.5E+1 '
      READ (S,'(F8.0)',IOSTAT=IOS) X
      WRITE (6,902) 'GOOD', IOS, X
      S = '-  7'
      READ (S,'(I4)',IOSTAT=IOS) I
      WRITE (6,900) 'GOOD', IOS, I
C list-directed
      J = -9
      S = '12 ABC'
      READ (S,*,IOSTAT=IOS) I, J
      WRITE (6,900) 'LIST', IOS, I, J
      S = '1.5'
      READ (S,*,IOSTAT=IOS) J
      WRITE (6,900) 'LINT', IOS, J
      S = '1.5E2 2.'
      READ (S,*,IOSTAT=IOS) X, D
      WRITE (6,902) 'LREA', IOS, X, D
      C = (-9.0,-9.0)
      S = '(1.0,Q)'
      READ (S,*,IOSTAT=IOS) C
      WRITE (6,904) 'LCPX', IOS, C
C an item the format does not suit, a bad format
      S = 'T'
      READ (S,'(L4)',IOSTAT=IOS) X
      WRITE (6,902) 'TYPE', IOS, X
      F = '(I5,Q3)'
      READ (S,F,IOSTAT=IOS) I, J
      WRITE (6,900) 'RFMT', IOS, I, J
      WRITE (S,F,IOSTAT=IOS) I, J
      WRITE (6,900) 'WFMT', IOS
C no DD for the unit
      READ (44,'(I5)',IOSTAT=IOS) I
      WRITE (6,900) 'RNDD', IOS, I
      WRITE (45,'(I5)',ERR=20) I
      WRITE (6,*) 'WRONG WAY'
   20 WRITE (6,900) 'WNDD'
      WRITE (45,*,IOSTAT=IOS) I, X, D, L, C, S
      WRITE (6,900) 'LNDD', IOS
      WRITE (45,IOSTAT=IOS) I
      WRITE (6,900) 'UNDD', IOS
      WRITE (45,GRP,IOSTAT=IOS)
      WRITE (6,900) 'NNDD', IOS
C an internal file too short, and one that is not
      W = 'KEEP'
      WRITE (W,'(I8)',IOSTAT=IOS) 5
      WRITE (6,905) 'WINT', IOS, W
      WRITE (W,'(I4/I4)',IOSTAT=IOS) 6, 7
      WRITE (6,905) 'WREC', IOS, W
      WRITE (W,'(I4)',IOSTAT=IOS) 8
      WRITE (6,905) 'WOK ', IOS, W
C an unformatted record shorter than the list; the next READ is good
      I = 5
      WRITE (1,IOSTAT=IOS) I
      WRITE (1) I, I+1, I+2
      WRITE (6,900) 'WUNF', IOS
      REWIND 1
      I = 0
      READ (1,IOSTAT=IOS) I, J
      WRITE (6,900) 'RUNF', IOS, I, J
      READ (1,ERR=30) IA
      WRITE (6,900) 'NEXT', 0, IA(3)
      GO TO 31
   30 WRITE (6,*) 'WRONG WAY'
C ERR= and END= on one READ: each its own way
   31 S = '    3'
      READ (S,'(I5/I5)',ERR=32,END=33) I, J
   32 WRITE (6,*) 'WRONG WAY'
   33 READ (S,'(I5,F3.0)',ERR=34,END=32) I, X
      WRITE (6,900) 'BOTH', 0, I
C a unit with an error is as it was for the statements after it
   34 REWIND 1
      READ (1) I
      WRITE (6,900) 'LAST', 0, I
      STOP
  900 FORMAT (' >', A, 4I6)
  901 FORMAT (' >', A, F9.3)
  902 FORMAT (' >', A, I6, 2F9.3)
  903 FORMAT (' >', A, I6, L4)
  904 FORMAT (' >', A, I6, 2F9.3)
  905 FORMAT (' >', A, I6, 1X, A)
      END
