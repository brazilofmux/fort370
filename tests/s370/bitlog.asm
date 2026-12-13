* main
F77MAIN  CSECT
         USING *,15
         B     L00009
         DC    AL1(7),CL7'F77MAIN'
L00009   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00010
L00011   DC    A(S00000)
L00010   L     15,L00011
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00004   DS    0H
         LA    1,P00012
         L     15,C00013
         BALR  14,15
         LA    1,P00014
         L     15,C00015
         BALR  14,15
         LA    1,P00016
         L     15,C00015
         BALR  14,15
         LA    1,P00017
         L     15,C00015
         BALR  14,15
         LA    1,P00018
         L     15,C00015
         BALR  14,15
         L     15,C00019
         BALR  14,15
L00005   DS    0H
         LA    1,P00020
         L     15,C00013
         BALR  14,15
         LA    1,P00021
         L     15,C00015
         BALR  14,15
         L     15,C00019
         BALR  14,15
L00006   DS    0H
         LA    1,P00022
         L     15,C00013
         BALR  14,15
         LA    1,P00023
         L     15,C00024
         BALR  14,15
         LA    1,P00025
         L     15,C00024
         BALR  14,15
         LA    1,P00025
         L     15,C00024
         BALR  14,15
         LA    1,P00023
         L     15,C00024
         BALR  14,15
         LA    1,P00025
         L     15,C00024
         BALR  14,15
         L     15,C00019
         BALR  14,15
L00007   DS    0H
L00008   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00000   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00012   DC    F'6'
         DC    A(Q00001)
P00014   DC    F'8'
P00016   DC    F'14'
P00017   DC    F'6'
P00018   DC    F'-13'
P00020   DC    F'6'
         DC    A(Q00002)
P00021   DC    F'-7'
P00022   DC    F'6'
         DC    A(Q00003)
P00023   DC    F'0'
P00025   DC    F'1'
         DS    XL4
C00013   DC    V(F77WRBEG)
C00015   DC    V(F77WRI)
C00019   DC    V(F77WREND)
C00024   DC    V(F77WRL)
Q00001   DC    C'('' >INT '',4I5)'
Q00002   DC    C'('' >EQV '',Z8)'
Q00003   DC    C'('' >LOG '',5L2)'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
