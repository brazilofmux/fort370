* main
F77MAIN  CSECT
         USING *,15
         B     L00020
         DC    AL1(7),CL7'F77MAIN'
L00020   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00021
L00022   DC    A(S00000)
L00021   L     15,L00022
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00015   DS    0H
         LA    1,P00023
         L     15,C00024
         BALR  14,15
         LA    15,1
         ST    15,T00005
         LA    1,P00025
         L     15,C00026
         BALR  14,15
         MVC   T00006(4),C00027
         LA    1,P00028
         L     15,C00026
         BALR  14,15
         MVC   T00011(8),C00029
         LA    1,P00030
         L     15,C00026
         BALR  14,15
         LA    1,P00031
         L     15,C00026
         BALR  14,15
         L     15,C00032
         BALR  14,15
         LA    1,P00023
         L     15,C00024
         BALR  14,15
         LA    15,4
         ST    15,T00007
         LA    1,P00033
         L     15,C00026
         BALR  14,15
         MVC   T00008(4),C00034
         LA    1,P00035
         L     15,C00026
         BALR  14,15
         MVC   T00012(8),C00036
         LA    1,P00037
         L     15,C00026
         BALR  14,15
         LA    1,P00038
         L     15,C00026
         BALR  14,15
         L     15,C00032
         BALR  14,15
         LA    1,P00023
         L     15,C00039
         BALR  14,15
         LA    1,P00023
         L     15,C00040
         BALR  14,15
         LA    1,P00041
         L     15,C00042
         BALR  14,15
         LA    1,P00043
         L     15,C00044
         BALR  14,15
         LA    1,P00045
         L     15,C00044
         BALR  14,15
         LA    1,P00046
         L     15,C00044
         BALR  14,15
         LA    1,P00047
         L     15,C00044
         BALR  14,15
         L     15,C00048
         BALR  14,15
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     3,T00009                I
         LR    0,3
         ST    0,P00051+0
         LA    1,P00051
         L     15,C00052
         BALR  14,15
         LE    0,T00010                X
         STE   0,S00000+272
         LE    0,S00000+272
         STE   0,P00053+0
         LA    1,P00053
         L     15,C00054
         BALR  14,15
         LD    0,T00013                D
         STD   0,S00000+272
         LD    0,S00000+272
         STD   0,P00055+0
         LA    1,P00055
         L     15,C00056
         BALR  14,15
         LA    1,P00047
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
         LA    1,P00041
         L     15,C00042
         BALR  14,15
         LA    1,P00043
         L     15,C00044
         BALR  14,15
         LA    1,P00045
         L     15,C00044
         BALR  14,15
         LA    1,P00046
         L     15,C00044
         BALR  14,15
         LA    1,P00047
         L     15,C00044
         BALR  14,15
         L     15,C00048
         BALR  14,15
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     3,T00009                I
         LR    0,3
         ST    0,P00051+0
         LA    1,P00051
         L     15,C00052
         BALR  14,15
         LE    0,T00010                X
         STE   0,S00000+272
         LE    0,S00000+272
         STE   0,P00053+0
         LA    1,P00053
         L     15,C00054
         BALR  14,15
         LD    0,T00013                D
         STD   0,S00000+272
         LD    0,S00000+272
         STD   0,P00055+0
         LA    1,P00055
         L     15,C00056
         BALR  14,15
         LA    1,P00047
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
         LA    1,P00059
         L     15,C00042
         BALR  14,15
         LR    2,15
         C     2,C00060
         BC    8,L00017
L00016   DS    0H
         LA    1,P00043
         L     15,C00044
         BALR  14,15
         L     15,C00048
         BALR  14,15
         LR    2,15
         C     2,C00060
         BC    8,L00017
L00018   DS    0H
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         LA    1,P00061
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00017   DS    0H
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         LA    1,P00062
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
         LA    1,P00023
         L     15,C00063
         BALR  14,15
         LA    1,P00023
         L     15,C00063
         BALR  14,15
         LA    1,P00041
         L     15,C00042
         BALR  14,15
         LA    1,P00043
         L     15,C00044
         BALR  14,15
         L     15,C00048
         BALR  14,15
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     3,T00009                I
         LR    0,3
         ST    0,P00051+0
         LA    1,P00051
         L     15,C00052
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00019   DS    0H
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
T00005   DS    XL4
         DS    XL4
T00006   DS    XL4
         DS    XL4
T00007   DS    XL4
         DS    XL4
T00008   DS    XL4
         DS    XL4
T00009   DS    XL4
         DS    XL4
T00010   DS    XL4
         DS    XL4
T00011   DS    XL8
T00012   DS    XL8
T00013   DS    XL12
         DS    XL4
T00014   DS    XL12
         DS    XL4
         DS    1D
P00023   DC    F'7'
P00025   DC    A(T00005)
         DC    F'4'
P00028   DC    A(T00006)
         DC    F'4'
P00030   DC    A(T00011)
         DC    F'8'
P00031   DC    A(Q00001)
         DC    F'6'
P00033   DC    A(T00007)
         DC    F'4'
P00035   DC    A(T00008)
         DC    F'4'
P00037   DC    A(T00012)
         DC    F'8'
P00038   DC    A(Q00002)
         DC    F'6'
P00041   DC    F'7'
         DC    F'0'
P00043   DC    A(T00009)
         DC    F'4'
P00045   DC    A(T00010)
         DC    F'4'
P00046   DC    A(T00013)
         DC    F'8'
P00047   DC    A(T00014)
         DC    F'6'
P00049   DC    F'6'
         DC    F'0'
P00051   DC    A(0)
P00053   DC    A(0)
         DS    F
P00055   DC    A(0)
         DC    A(0)
P00059   DC    F'7'
         DC    F'9'
P00061   DC    A(Q00003)
         DC    F'6'
P00062   DC    A(Q00004)
         DC    F'6'
C00029   DC    X'4138000000000000'
C00036   DC    X'4168000000000000'
C00024   DC    V(F77WUBEG)
C00026   DC    V(F77WU)
C00027   DC    X'41280000'
C00032   DC    V(F77WUEND)
C00034   DC    X'41580000'
C00039   DC    V(F77ENDF)
C00040   DC    V(F77REWND)
C00042   DC    V(F77RUBEG)
C00044   DC    V(F77RU)
C00048   DC    V(F77RUEND)
C00050   DC    V(F77WRBEG)
C00052   DC    V(F77WRI)
C00054   DC    V(F77WRR)
C00056   DC    V(F77WRD)
C00057   DC    V(F77WRA)
C00058   DC    V(F77WREND)
C00060   DC    F'1'
C00063   DC    V(F77BKSP)
Q00001   DC    C'ABCDEF'
Q00002   DC    C'GHIJKL'
Q00003   DC    C'NO EOF'
Q00004   DC    C'EOF OK'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
