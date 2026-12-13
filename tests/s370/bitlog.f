C     .AND., .OR., .NOT., .EQV. and .NEQV. between INTEGER values are
C     bitwise and give an INTEGER; between LOGICAL values, a LOGICAL.
C     A LOGICAL statement function's dummy stays LOGICAL.
      PROGRAM BITLOG
      INTEGER I, J
      LOGICAL P, Q, LNOT, LF
      LNOT(P) = .NOT. P
      I = 12
      J = 10
      WRITE (6,10) I .AND. J, I .OR. J, I .NEQV. J, .NOT. I
   10 FORMAT (' >INT ', 4I5)
      WRITE (6,11) I .EQV. J
   11 FORMAT (' >EQV ', Z8)
      P = .TRUE.
      Q = .FALSE.
      LF = LNOT(Q)
      WRITE (6,12) P .AND. Q, P .OR. Q, P .NEQV. Q, LNOT(P), LF
   12 FORMAT (' >LOG ', 5L2)
      END
