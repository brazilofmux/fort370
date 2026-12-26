* main
F77MAIN  CSECT
         USING *,15
         B     L00021
         DC    AL1(7),CL7'F77MAIN'
L00021   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00022
L00023   DC    A(S00000)
L00022   L     15,L00023
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00015   DS    0H
         LA    1,P00024
         L     15,C00025
         BALR  14,15
         LA    1,P00026
         L     15,C00027
         BALR  14,15
         LA    1,P00028
         L     15,C00029
         BALR  14,15
         LA    1,P00030
         L     15,C00031
         BALR  14,15
         L     15,C00032
         BALR  14,15
         LA    1,P00033
         L     15,C00034
         BALR  14,15
         L     3,T00008                I
         LR    0,3
         ST    0,P00035+0
         LA    1,P00035
         L     15,C00036
         BALR  14,15
         LE    0,T00009                X
         STE   0,S00000+248
         LE    0,S00000+248
         STE   0,P00037+0
         LA    1,P00037
         L     15,C00038
         BALR  14,15
         L     15,C00039
         BALR  14,15
         LA    1,P00040
         L     15,C00025
         BALR  14,15
         LA    1,P00026
         L     15,C00027
         BALR  14,15
         LA    1,P00041
         L     15,C00029
         BALR  14,15
         LA    1,P00042
         L     15,C00031
         BALR  14,15
         L     15,C00032
         BALR  14,15
         LA    1,P00033
         L     15,C00034
         BALR  14,15
         L     3,T00010                J
         LR    0,3
         ST    0,P00035+0
         LA    1,P00035
         L     15,C00036
         BALR  14,15
         LE    0,T00011                Y
         STE   0,S00000+248
         LE    0,S00000+248
         STE   0,P00037+0
         LA    1,P00037
         L     15,C00038
         BALR  14,15
         L     15,C00039
         BALR  14,15
         LA    1,P00043
         L     15,C00025
         BALR  14,15
         LA    1,P00044
         L     15,C00027
         BALR  14,15
         LA    1,P00045
         L     15,C00029
         BALR  14,15
         LA    1,P00046
         L     15,C00029
         BALR  14,15
         L     15,C00032
         BALR  14,15
         LA    1,P00047
         L     15,C00034
         BALR  14,15
         L     3,T00012                L
         LR    0,3
         ST    0,P00035+0
         LA    1,P00035
         L     15,C00048
         BALR  14,15
         L     3,T00013                M
         LR    0,3
         ST    0,P00035+0
         LA    1,P00035
         L     15,C00048
         BALR  14,15
         L     15,C00039
         BALR  14,15
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         B     L00020
L00016   DS    0H
L00017   DS    0H
L00018   DS    0H
L00019   DS    0H
L00020   DS    0H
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
T00008   DS    XL4
         DS    XL4
T00009   DS    XL4
         DS    XL4
T00010   DS    XL4
         DS    XL4
T00011   DS    XL4
         DS    XL4
T00012   DS    XL8
T00013   DS    XL8
T00014   DS    XL20
         DS    XL4
         DS    1D
P00024   DC    A(T00014)
         DC    F'13'
         DC    A(Q00001)
         DC    F'11'
P00026   DC    A(T00014)
         DC    F'13'
         DC    F'1'
         DC    A(Q00002)
         DC    F'0'
P00028   DC    A(T00008)
P00030   DC    A(T00009)
P00033   DC    F'6'
         DC    A(Q00003)
P00035   DC    A(0)
P00037   DC    A(0)
P00040   DC    A(T00014)
         DC    F'13'
         DC    A(Q00004)
         DC    F'9'
P00041   DC    A(T00010)
P00042   DC    A(T00011)
P00043   DC    A(T00014)
         DC    F'13'
         DC    A(Q00005)
         DC    F'6'
P00044   DC    A(T00014)
         DC    F'13'
         DC    F'1'
         DC    A(Q00006)
         DC    F'0'
P00045   DC    A(T00012)
P00046   DC    A(T00013)
P00047   DC    F'6'
         DC    A(Q00007)
P00049   DC    F'0'
         DS    XL4
C00025   DC    V(F77STRCP)
C00027   DC    V(F77RDBI)
C00029   DC    V(F77RDI)
C00031   DC    V(F77RDR)
C00032   DC    V(F77RDEND)
C00034   DC    V(F77WRBEG)
C00036   DC    V(F77WRI)
C00038   DC    V(F77WRR)
C00039   DC    V(F77WREND)
C00048   DC    V(F77WRL)
C00050   DC    V(EXIT)
Q00002   DC    C'(I5,F8.0)'
Q00006   DC    C'(2L4)'
Q00003   DC    C'('' >NUM'',I8,E16.7)'
Q00007   DC    C'('' >LOG'',2L4)'
Q00001   DC    C'12X451.2+0Z'
Q00004   DC    C'1,2  12,5'
Q00005   DC    C'XY  XT'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
