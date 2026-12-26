C A character that is no digit in a numeric field, with neither ERR=
C nor IOSTAT=: IHC215I and a zero for it, as FORTRAN H; a LOGICAL
C field is read by its first T or F, .FALSE. without one.
      LOGICAL L, M
      CHARACTER*13 S
      S = '12X451.2+0Z'
      READ (S,10) I, X
      WRITE (6,20) I, X
      S = '1,2  12,5'
      READ (S,10) J, Y
      WRITE (6,20) J, Y
      S = 'XY  XT'
      READ (S,11) L, M
      WRITE (6,21) L, M
      STOP
   10 FORMAT (I5, F8.0)
   11 FORMAT (2L4)
   20 FORMAT (5H >NUM, I8, E16.7)
   21 FORMAT (5H >LOG, 2L4)
      END
