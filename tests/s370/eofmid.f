C     The end of the file met inside a READ's list, or at its start,
C     goes to END= and sets IOSTAT= to -1, and the items not reached
C     keep their values.  It ended the program inside the list, and
C     with IOSTAT= alone a list-directed READ ended it at the start too
C     and a formatted one zeroed its items.
C     Unit 1 holds the two records "    3" and "    4".
      PROGRAM EOFMID
      INTEGER A(5)
      REAL X
      COMPLEX Z
      CHARACTER*4 C
      CHARACTER*5 R(2)
      NAMELIST /GRP/ J
      DATA A /5*-9/
      WRITE (1,10) 3, 4
   10 FORMAT (I5)
      REWIND 1
      I = -9
      J = -9
      K = -9
      READ (1,*,END=20) I, J, K
      WRITE (6,90)
   20 WRITE (6,91) 'LIST', I, J, K
      REWIND 1
      K = -9
      READ (1,10,END=30) I, J, K
      WRITE (6,90)
   30 WRITE (6,91) 'REVT', I, J, K
      REWIND 1
      K = -9
      READ (1,35,END=40) I, J, K
   35 FORMAT (I5/I5/I5)
      WRITE (6,90)
   40 WRITE (6,91) 'SLSH', I, J, K
      REWIND 1
      READ (1,*,END=50) N, (A(I), I=1,N)
      WRITE (6,90)
   50 WRITE (6,91) 'LOOP', N, A
      REWIND 1
      X = -9.0
      Z = (-9.0,-9.0)
      C = 'KEPT'
      READ (1,*,IOSTAT=IOS) I, J, X, Z, C
      WRITE (6,91) 'IOST', IOS, I, J
      WRITE (6,92) X, Z, C
C     at the start, with IOSTAT= alone, and an ERR= not to be taken
      I = -9
      READ (1,*,IOSTAT=IOS,ERR=80) I
      WRITE (6,91) 'STRT', IOS, I
      READ (1,10,IOSTAT=IOS) I
      WRITE (6,91) 'STRF', IOS, I
      J = -9
      READ (1,GRP,IOSTAT=IOS)
      WRITE (6,91) 'NMLS', IOS, J
C     an internal file, and unformatted records
      R(1) = '    6'
      R(2) = '    7'
      K = -9
      READ (R,10,END=60) I, J, K
      WRITE (6,90)
   60 WRITE (6,91) 'INTF', I, J, K
      WRITE (2) 8
      REWIND 2
      READ (2,IOSTAT=IOS) I
      WRITE (6,91) 'UNF1', IOS, I
      READ (2,IOSTAT=IOS) I
      WRITE (6,91) 'UNF2', IOS, I
C     and a READ that has what it asks for goes on
      REWIND 1
      READ (1,*,END=80,IOSTAT=IOS) I, J
      WRITE (6,91) 'FULL', IOS, I, J
      STOP
   80 WRITE (6,90)
   90 FORMAT (' >WRONG WAY')
   91 FORMAT (' >', A4, 6I5)
   92 FORMAT (' >KEPT', 3F6.1, 1X, A4)
      END
