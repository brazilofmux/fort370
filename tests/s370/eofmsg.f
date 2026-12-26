C     A READ that meets the end of the data set with no END= or IOSTAT=
C     ends the program as FORTRAN H's does: IHC900I, IHC217I with the
C     unit and the traceback on FT06F001, and return code 16.  Unit 1
C     holds one record.  The data set's end with END= is the program's.
      PROGRAM EOFMSG
      WRITE (1,10) 17
      REWIND 1
      CALL GETN(N)
      WRITE (6,20) N
      READ (1,10,END=30) N
      WRITE (6,40)
   30 WRITE (6,50)
      REWIND 1
      CALL GETN(N)
      CALL GETN(N)
      WRITE (6,40)
   10 FORMAT (I5)
   20 FORMAT (' >N =', I5)
   40 FORMAT (' >NOT REACHED')
   50 FORMAT (' >END= TAKEN')
      END
      SUBROUTINE GETN(N)
      READ (1,10) N
   10 FORMAT (I5)
      END
