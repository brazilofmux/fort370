C An error with ERR= or IOSTAT= on direct access, and on a unit whose
C error has gone before: the statements after it are as they were.
      INTEGER I, IOS, K(6)
      CHARACTER*20 S
      DATA K /1,2,3,4,5,6/
      OPEN (21, ACCESS='DIRECT', RECL=12)
      WRITE (21,REC=1,IOSTAT=IOS) 1, 2, 3
      WRITE (6,900) 'W1  ', IOS
      WRITE (21,REC=2,IOSTAT=IOS) K
      WRITE (6,900) 'WLNG', IOS
      WRITE (21,REC=2) 4, 5, 6
      READ (21,REC=1,IOSTAT=IOS) K
      WRITE (6,900) 'RLNG', IOS, K
      READ (21,REC=2,IOSTAT=IOS) K(1), K(2), K(3)
      WRITE (6,900) 'R2  ', IOS, K(1), K(2), K(3)
      READ (21,REC=99,ERR=10) K(1)
      WRITE (6,*) 'WRONG WAY'
   10 WRITE (6,900) 'RNO '
      READ (21,IOSTAT=IOS) K(1)
      WRITE (6,900) 'NREC', IOS
      CLOSE (21)
      OPEN (22, ACCESS='DIRECT', RECL=20, FORM='FORMATTED')
      WRITE (22,'(A)',REC=1,IOSTAT=IOS) 'ABC'
      WRITE (6,900) 'F1  ', IOS
      WRITE (22,'(A,I30)',REC=2,IOSTAT=IOS) 'ABC', 5
      WRITE (6,900) 'FLNG', IOS
      WRITE (22,'(A)',REC=2) 'DEF'
      S = 'KEPT'
      READ (22,'(A)',REC=77,IOSTAT=IOS) S
      WRITE (6,901) 'FNO ', IOS, S
      READ (22,'(A)',REC=2,IOSTAT=IOS) S
      WRITE (6,901) 'F2  ', IOS, S
      STOP
  900 FORMAT (' >', A, 7I4)
  901 FORMAT (' >', A, I4, 1X, A)
      END
