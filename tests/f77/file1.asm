* main
F77MAIN  CSECT
         USING *,15
         B     L00043
         DC    AL1(7),CL7'F77MAIN'
L00043   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00044
L00045   DC    A(S00000)
L00044   L     15,L00045
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00017   DS    0H
         LA    1,P00046
         L     15,C00047
         BALR  14,15
         LA    15,1
         ST    15,T00015               I
L00018   DS    0H
         LD    0,C00048
         STD   0,S00000+208
         LH    6,C00049
         LA    7,0
         LA    2,3
L00019   DS    0H
         L     3,T00015                I
         LR    0,3
         X     0,C00050
         ST    0,S00000+84
         LD    0,S00000+80
         SD    0,C00051
         MD    0,C00048
         STD   0,T00016                X
         LA    1,P00052
         L     15,C00053
         BALR  14,15
         L     4,T00015                I
         LR    0,4
         ST    0,P00054+0
         LA    1,P00054
         L     15,C00055
         BALR  14,15
         LD    0,T00016                X
         STD   0,S00000+216
         LD    0,S00000+216
         STD   0,P00056+0
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00021   DS    0H
L00022   DS    0H
         L     3,T00015                I
         A     3,C00059
         ST    3,T00015                I
         BXH   2,6,L00019
L00020   DS    0H
         LA    1,P00060
         L     15,C00061
         BALR  14,15
         LA    1,P00062
         L     15,C00047
         BALR  14,15
         MVC   S00000+208(8),C00063
         LA    2,0
L00023   DS    0H
         LA    1,P00064
         L     15,C00065
         BALR  14,15
         LR    3,15
         C     3,C00059
         BC    8,L00025
L00024   DS    0H
         LA    1,P00066
         L     15,C00067
         BALR  14,15
         LA    1,P00068
         L     15,C00069
         BALR  14,15
         L     15,C00070
         BALR  14,15
         LR    3,15
         C     3,C00059
         BC    8,L00025
L00026   DS    0H
         A     2,C00059
         LD    0,S00000+208
         AD    0,T00016                X
         STD   0,S00000+208
         B     L00023
L00025   DS    0H
         C     2,C00071
         BC    7,L00027
L00028   DS    0H
         LD    0,S00000+208
         SD    0,C00072
         LPDR  0,0
         LD    2,C00073
         CDR   2,0
         BC    4,L00029
L00030   DS    0H
         LA    1,P00074
         L     15,C00053
         BALR  14,15
         LR    0,2
         ST    0,P00054+0
         LA    1,P00054
         L     15,C00055
         BALR  14,15
         LD    0,S00000+208
         STD   0,P00056+0
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00031   DS    0H
         LA    1,P00075
         L     15,C00076
         BALR  14,15
         LA    1,P00077
         L     15,C00065
         BALR  14,15
         LA    1,P00066
         L     15,C00067
         BALR  14,15
         LA    1,P00068
         L     15,C00069
         BALR  14,15
         L     15,C00070
         BALR  14,15
         L     2,T00015                I
         C     2,C00059
         BC    7,L00032
L00033   DS    0H
         LD    0,T00016                X
         SD    0,C00048
         LPDR  0,0
         LD    2,C00073
         CDR   2,0
         BC    4,L00034
L00035   DS    0H
         LA    1,P00078
         L     15,C00053
         BALR  14,15
         L     3,T00015                I
         LR    0,3
         ST    0,P00054+0
         LA    1,P00054
         L     15,C00055
         BALR  14,15
         LD    0,T00016                X
         STD   0,S00000+208
         LD    0,S00000+208
         STD   0,P00056+0
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00036   DS    0H
         LA    1,P00079
         L     15,C00061
         BALR  14,15
         LA    1,P00080
         L     15,C00047
         BALR  14,15
         LA    1,P00081
         L     15,C00053
         BALR  14,15
         LA    1,P00082
         L     15,C00055
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00037   DS    0H
         LA    1,P00083
         L     15,C00061
         BALR  14,15
         LA    1,P00084
         L     15,C00047
         BALR  14,15
         LA    1,P00085
         L     15,C00065
         BALR  14,15
         LA    1,P00066
         L     15,C00067
         BALR  14,15
         L     15,C00070
         BALR  14,15
         L     2,T00015                I
         C     2,C00086
         BC    7,L00038
L00039   DS    0H
         LA    1,P00087
         L     15,C00053
         BALR  14,15
         L     3,T00015                I
         LR    0,3
         ST    0,P00054+0
         LA    1,P00054
         L     15,C00055
         BALR  14,15
         L     15,C00058
         BALR  14,15
L00040   DS    0H
         LA    1,P00088
         L     15,C00061
         BALR  14,15
         LA    1,P00089
         L     15,C00090
         BALR  14,15
         B     L00042
L00027   DS    0H
         LA    1,P00091
         L     15,C00090
         BALR  14,15
         B     L00042
L00029   DS    0H
         LA    1,P00092
         L     15,C00090
         BALR  14,15
         B     L00042
L00032   DS    0H
         LA    1,P00093
         L     15,C00090
         BALR  14,15
         B     L00042
L00034   DS    0H
         LA    1,P00094
         L     15,C00090
         BALR  14,15
         B     L00042
L00038   DS    0H
         LA    1,P00095
         L     15,C00090
         BALR  14,15
         B     L00042
L00041   DS    0H
L00042   DS    0H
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
T00015   DS    XL8
T00016   DS    XL20
         DS    XL4
         DS    2D
P00046   DC    F'8'
         DC    A(Q00001)
         DC    F'12'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
P00052   DC    F'8'
         DC    A(Q00005)
P00054   DC    A(0)
P00056   DC    A(0)
         DC    A(0)
P00060   DC    F'8'
         DC    F'0'
         DC    F'0'
P00062   DC    F'8'
         DC    A(Q00002)
         DC    F'12'
         DC    A(Q00003)
         DC    F'3'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
P00064   DC    F'8'
         DC    A(Q00005)
         DC    F'9'
P00066   DC    A(T00015)
P00068   DC    A(T00016)
P00074   DC    F'6'
         DC    A(Q00004)
P00075   DC    F'8'
P00077   DC    F'8'
         DC    A(Q00005)
         DC    F'0'
P00078   DC    F'6'
         DC    A(Q00006)
P00079   DC    F'8'
         DC    A(Q00007)
         DC    F'6'
P00080   DC    F'9'
         DC    A(Q00008)
         DC    F'12'
         DC    A(Q00009)
         DC    F'3'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
P00081   DC    F'9'
         DC    A(Q00010)
P00082   DC    F'77'
P00083   DC    F'9'
         DC    F'0'
         DC    F'0'
P00084   DC    F'9'
         DC    A(Q00011)
         DC    F'12'
         DC    A(Q00012)
         DC    F'3'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
P00085   DC    F'9'
         DC    A(Q00010)
         DC    F'0'
P00087   DC    F'6'
         DC    A(Q00013)
P00088   DC    F'9'
         DC    A(Q00014)
         DC    F'6'
P00089   DC    F'0'
P00091   DC    F'1'
P00092   DC    F'2'
P00093   DC    F'3'
P00094   DC    F'4'
P00095   DC    F'5'
C00048   DC    X'4118000000000000'
C00051   DC    X'4E00000080000000'
C00063   DC    X'0000000000000000'
C00072   DC    X'4190000000000000'
C00073   DC    X'3944B82FA09B5A53'
C00047   DC    V(F77OPEN)
C00050   DC    F'-2147483648'
C00053   DC    V(F77WRBEG)
C00055   DC    V(F77WRI)
C00057   DC    V(F77WRD)
C00058   DC    V(F77WREND)
C00059   DC    F'1'
C00061   DC    V(F77CLOSE)
C00065   DC    V(F77RDBEG)
C00067   DC    V(F77RDI)
C00069   DC    V(F77RDD)
C00070   DC    V(F77RDEND)
C00071   DC    F'3'
C00076   DC    V(F77REWND)
C00086   DC    F'77'
C00090   DC    V(EXIT)
C00049   DC    H'-1'
Q00005   DC    C'(I4,F10.3)'
Q00004   DC    C'(''N='',I3,'' SUM='',F10.3)'
Q00006   DC    C'(''FIRST'',I3,F10.3)'
Q00010   DC    C'(I6)'
Q00013   DC    C'(''BACK'',I4)'
Q00001   DC    C'scratch1.dat'
Q00002   DC    C'scratch1.dat'
Q00003   DC    C'OLD'
Q00007   DC    C'DELETE'
Q00008   DC    C'scratch1.dat'
Q00009   DC    C'NEW'
Q00011   DC    C'scratch1.dat'
Q00012   DC    C'OLD'
Q00014   DC    C'DELETE'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
