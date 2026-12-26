* main
F77MAIN  CSECT
         USING *,15
         B     L00054
         DC    AL1(7),CL7'F77MAIN'
L00054   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00055
L00056   DC    A(S00000)
L00055   L     15,L00056
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00010   DS    0H
         LA    1,P00057
         L     15,C00058
         BALR  14,15
         LA    15,1
         ST    15,T00003               K
         LA    4,T00009-4
         LA    2,5
L00011   DS    0H
         C     2,C00059
         BC    2,L00012
L00013   DS    0H
         L     15,C00060
         BALR  14,15
         LE    0,T00009                A
         SE    0,C00061
         LPER  0,0
         LE    2,C00062
         CER   2,0
         BC    4,L00014
L00015   DS    0H
         LE    0,T00009+4              A
         SE    0,C00063
         LPER  0,0
         LE    2,C00062
         CER   2,0
         BC    4,L00016
L00017   DS    0H
         LE    0,T00009+8              A
         SE    0,C00063
         LPER  0,0
         LE    2,C00062
         CER   2,0
         BC    4,L00018
L00019   DS    0H
         LE    0,C00064
         AE    0,T00009+12             A
         LPER  0,0
         LE    2,C00062
         CER   2,0
         BC    4,L00020
L00021   DS    0H
         LE    0,T00009+16             A
         SE    0,C00065
         LPER  0,0
         LE    2,C00062
         CER   2,0
         BC    4,L00022
L00023   DS    0H
         LA    1,P00057
         L     15,C00058
         BALR  14,15
         LA    2,4
         LA    3,4
L00024   DS    0H
         C     3,C00059
         BC    2,L00025
L00026   DS    0H
         L     15,C00060
         BALR  14,15
         L     2,T00008                B
         C     2,C00066
         BC    7,L00027
L00028   DS    0H
         L     2,T00008+12             B
         C     2,C00066
         BC    7,L00029
L00030   DS    0H
         LA    15,42
         ST    15,T00006               M3
         LA    1,P00057
         L     15,C00058
         BALR  14,15
         LA    1,P00067
         L     15,C00068
         BALR  14,15
         LA    1,P00069
         L     15,C00068
         BALR  14,15
         LA    1,P00070
         L     15,C00068
         BALR  14,15
         L     15,C00060
         BALR  14,15
         L     2,T00004                M1
         C     2,C00071
         BC    7,L00031
L00032   DS    0H
         L     2,T00005                M2
         C     2,C00072
         BC    7,L00033
L00034   DS    0H
         L     2,T00006                M3
         C     2,C00073
         BC    7,L00035
L00036   DS    0H
         LA    1,P00057
         L     15,C00058
         BALR  14,15
         LA    1,P00074
         L     15,C00068
         BALR  14,15
         L     15,C00060
         BALR  14,15
         L     2,T00003                K
         C     2,C00075
         BC    7,L00037
L00038   DS    0H
         MVC   S00000+288(8),C00076
         LA    4,0
L00039   DS    0H
         LA    1,P00077
         L     15,C00058
         BALR  14,15
         LR    2,15
         C     2,C00078
         BC    8,L00041
L00040   DS    0H
         LA    1,P00079
         L     15,C00080
         BALR  14,15
         L     15,C00060
         BALR  14,15
         LR    2,15
         C     2,C00078
         BC    8,L00041
L00042   DS    0H
         A     4,C00078
         LD    0,S00000+288
         AD    0,T00007                X
         STD   0,S00000+288
         B     L00039
L00012   DS    0H
         L     3,T00003                K
         SLL   3,2
         AR    3,4
         LR    0,3
         ST    0,P00081+0
         LA    1,P00081
         L     15,C00082
         BALR  14,15
         L     3,T00003                K
         A     3,C00078
         ST    3,T00003                K
         AH    2,C00083
         B     L00011
L00014   DS    0H
         LA    1,P00084
         L     15,C00085
         BALR  14,15
         B     L00053
L00016   DS    0H
         LA    1,P00086
         L     15,C00085
         BALR  14,15
         B     L00053
L00018   DS    0H
         LA    1,P00087
         L     15,C00085
         BALR  14,15
         B     L00053
L00020   DS    0H
         LA    1,P00088
         L     15,C00085
         BALR  14,15
         B     L00053
L00022   DS    0H
         LA    1,P00089
         L     15,C00085
         BALR  14,15
         B     L00053
L00025   DS    0H
         LR    4,2
         AH    4,C00090
         LA    5,T00008
         AR    5,4
         LR    0,5
         ST    0,P00081+0
         LA    1,P00081
         L     15,C00068
         BALR  14,15
         AH    3,C00083
         A     2,C00091
         B     L00024
L00027   DS    0H
         LA    1,P00092
         L     15,C00085
         BALR  14,15
         B     L00053
L00029   DS    0H
         LA    1,P00093
         L     15,C00085
         BALR  14,15
         B     L00053
L00031   DS    0H
         LA    1,P00094
         L     15,C00085
         BALR  14,15
         B     L00053
L00033   DS    0H
         LA    1,P00095
         L     15,C00085
         BALR  14,15
         B     L00053
L00035   DS    0H
         LA    1,P00096
         L     15,C00085
         BALR  14,15
         B     L00053
L00037   DS    0H
         LA    1,P00097
         L     15,C00085
         BALR  14,15
         B     L00053
L00041   DS    0H
         C     4,C00098
         BC    7,L00043
L00044   DS    0H
         LD    0,S00000+288
         SD    0,C00099
         LPDR  0,0
         LD    2,C00100
         CDR   2,0
         BC    4,L00045
L00046   DS    0H
         LA    1,P00101
         L     15,C00102
         BALR  14,15
         LA    15,1
         ST    15,T00003               K
         LA    2,5
L00047   DS    0H
         C     2,C00059
         BC    2,L00048
L00049   DS    0H
         L     15,C00103
         BALR  14,15
L00050   DS    0H
         LA    1,P00104
         L     15,C00102
         BALR  14,15
         LR    0,4
         ST    0,P00081+0
         LA    1,P00081
         L     15,C00105
         BALR  14,15
         LD    0,S00000+288
         STD   0,P00106+0
         LA    1,P00106
         L     15,C00107
         BALR  14,15
         L     15,C00103
         BALR  14,15
L00051   DS    0H
         LA    1,P00108
         L     15,C00085
         BALR  14,15
         B     L00053
L00043   DS    0H
         LA    1,P00109
         L     15,C00085
         BALR  14,15
         B     L00053
L00045   DS    0H
         LA    1,P00110
         L     15,C00085
         BALR  14,15
         B     L00053
L00048   DS    0H
         L     3,T00003                K
         SLL   3,2
         LE    0,T00009-4(3)           A
         STE   0,S00000+296
         LE    0,S00000+296
         STE   0,P00111+0
         LA    1,P00111
         L     15,C00112
         BALR  14,15
         L     3,T00003                K
         A     3,C00078
         ST    3,T00003                K
         AH    2,C00083
         B     L00047
L00052   DS    0H
L00053   DS    0H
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
T00003   DS    XL8
T00004   DS    XL8
T00005   DS    XL8
T00006   DS    XL8
T00007   DS    XL12
         DS    XL4
T00008   DS    XL20
         DS    XL4
T00009   DS    XL36
         DS    XL4
         DS    2D
P00057   DC    F'5'
         DC    F'0'
         DC    F'0'
P00067   DC    A(T00004)
P00069   DC    A(T00005)
P00070   DC    A(T00006)
P00074   DC    A(T00003)
P00077   DC    F'5'
         DC    F'0'
         DC    F'9'
P00079   DC    A(T00007)
P00081   DC    A(0)
P00084   DC    F'1'
P00086   DC    F'2'
P00087   DC    F'3'
P00088   DC    F'4'
P00089   DC    F'5'
P00092   DC    F'6'
P00093   DC    F'7'
P00094   DC    F'8'
P00095   DC    F'9'
P00096   DC    F'10'
P00097   DC    F'11'
P00101   DC    F'6'
         DC    A(Q00001)
P00104   DC    F'6'
         DC    A(Q00002)
         DS    F
P00106   DC    A(0)
         DC    A(0)
P00108   DC    F'0'
P00109   DC    F'12'
P00110   DC    F'13'
         DS    F
P00111   DC    A(0)
         DS    XL4
C00076   DC    X'0000000000000000'
C00099   DC    X'4190000000000000'
C00100   DC    X'3944B82FA09B5A53'
C00058   DC    V(F77RDBEG)
C00059   DC    F'0'
C00060   DC    V(F77RDEND)
C00061   DC    X'41180000'
C00062   DC    X'3D68DB8C'
C00063   DC    X'41280000'
C00064   DC    X'41300000'
C00065   DC    X'41C80000'
C00066   DC    F'6'
C00068   DC    V(F77RDI)
C00071   DC    F'7'
C00072   DC    F'8'
C00073   DC    F'42'
C00075   DC    F'555'
C00078   DC    F'1'
C00080   DC    V(F77RDD)
C00082   DC    V(F77RDR)
C00085   DC    V(EXIT)
C00091   DC    F'4'
C00098   DC    F'3'
C00102   DC    V(F77WRBEG)
C00103   DC    V(F77WREND)
C00105   DC    V(F77WRI)
C00107   DC    V(F77WRD)
C00112   DC    V(F77WRR)
C00083   DC    H'-1'
C00090   DC    H'-4'
Q00001   DC    C'(5F8.2)'
Q00002   DC    C'(''N='',I3,'' SUM='',F12.4)'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
