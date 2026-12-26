* main
F77MAIN  CSECT
         USING *,15
         B     L00022
         DC    AL1(7),CL7'F77MAIN'
L00022   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00023
L00024   DC    A(S00000)
L00023   L     15,L00024
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00007   DS    0H
         LA    1,P00025
         L     15,C00026
         BALR  14,15
         LA    1,P00027
         L     15,C00028
         BALR  14,15
         L     15,C00029
         BALR  14,15
         LA    1,P00030
         L     15,C00031
         BALR  14,15
         LA    1,P00032
         L     15,C00033
         BALR  14,15
         LA    1,P00034
         L     15,C00035
         BALR  14,15
         L     15,C00036
         BALR  14,15
L00009   DS    0H
L00008   DS    0H
         LA    1,P00037
         L     15,C00026
         BALR  14,15
         L     3,T00006                N
         LR    0,3
         ST    0,P00038+0
         LA    1,P00038
         L     15,C00028
         BALR  14,15
         L     15,C00029
         BALR  14,15
         LA    1,P00039
         L     15,C00033
         BALR  14,15
         LR    2,15
         C     2,C00040
         BC    8,L00011
L00010   DS    0H
         LA    1,P00034
         L     15,C00035
         BALR  14,15
         L     15,C00036
         BALR  14,15
         LR    2,15
         C     2,C00040
         BC    8,L00011
L00012   DS    0H
         LA    1,P00041
         L     15,C00026
         BALR  14,15
         L     15,C00029
         BALR  14,15
L00011   DS    0H
         LA    1,P00042
         L     15,C00026
         BALR  14,15
         L     15,C00029
         BALR  14,15
         LA    1,P00030
         L     15,C00031
         BALR  14,15
         LA    1,P00032
         L     15,C00033
         BALR  14,15
         LA    1,P00034
         L     15,C00035
         BALR  14,15
         L     15,C00036
         BALR  14,15
L00014   DS    0H
L00013   DS    0H
         LA    1,P00032
         L     15,C00033
         BALR  14,15
         LA    1,P00034
         L     15,C00035
         BALR  14,15
         L     15,C00036
         BALR  14,15
L00016   DS    0H
L00015   DS    0H
         LA    1,P00041
         L     15,C00026
         BALR  14,15
         L     15,C00029
         BALR  14,15
L00017   DS    0H
L00018   DS    0H
L00019   DS    0H
L00020   DS    0H
L00021   DS    0H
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
T00006   DS    XL4
         DS    XL4
P00025   DC    F'1'
         DC    A(Q00001)
P00027   DC    F'17'
P00030   DC    F'1'
P00032   DC    F'1'
         DC    A(Q00002)
         DC    F'0'
P00034   DC    A(T00006)
P00037   DC    F'6'
         DC    A(Q00003)
P00038   DC    A(0)
P00039   DC    F'1'
         DC    A(Q00001)
         DC    F'9'
P00041   DC    F'6'
         DC    A(Q00004)
P00042   DC    F'6'
         DC    A(Q00005)
C00026   DC    V(F77WRBEG)
C00028   DC    V(F77WRI)
C00029   DC    V(F77WREND)
C00031   DC    V(F77REWND)
C00033   DC    V(F77RDBEG)
C00035   DC    V(F77RDI)
C00036   DC    V(F77RDEND)
C00040   DC    F'1'
Q00001   DC    C'(I5)'
Q00003   DC    C'('' >N ='',I5)'
Q00004   DC    C'('' >NOT REACHED'')'
Q00005   DC    C'('' >END= TAKEN'')'
Q00002   DC    C'(I5)'
* GETN
GETN     CSECT
         USING *,15
         B     L00047
         DC    AL1(4),CL7'GETN'
L00047   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00048
L00049   DC    A(S00043)
L00048   L     15,L00049
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00043,13
         ST    1,S00043+72
L00044   DS    0H
         L     3,0(,1)
         LA    3,0(,3)
         LA    1,P00050
         L     15,C00051
         BALR  14,15
         LR    0,3
         ST    0,P00052+0
         LA    1,P00052
         L     15,C00053
         BALR  14,15
         L     15,C00054
         BALR  14,15
L00045   DS    0H
         LA    0,0
L00046   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00043   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00050   DC    F'1'
         DC    A(Q00002)
         DC    F'0'
P00052   DC    A(0)
C00051   DC    V(F77RDBEG)
C00053   DC    V(F77RDI)
C00054   DC    V(F77RDEND)
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
