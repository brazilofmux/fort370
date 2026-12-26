* main
F77MAIN  CSECT
         USING *,15
         B     L00065
         DC    AL1(7),CL7'F77MAIN'
L00065   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00066
L00067   DC    A(S00000)
L00066   L     15,L00067
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00032   DS    0H
         L     2,C00069
         LA    1,P00070
         L     15,C00071
         BALR  14,15
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00074
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00033   DS    0H
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LH    15,C00078
         ST    15,T00024               I
         LH    15,C00078
         ST    15,T00023               J
         LH    15,C00078
         ST    15,T00025               K
         LA    1,P00079
         L     15,C00080
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00035
L00034   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         LA    1,P00085
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00035
L00036   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00035   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00089
         L     15,C00090
         BALR  14,15
         L     4,T00024                I
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00023                J
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00025                K
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LH    15,C00078
         ST    15,T00025               K
         LA    1,P00092
         L     15,C00080
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00038
L00037   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         LA    1,P00085
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00038
L00039   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00038   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00093
         L     15,C00090
         BALR  14,15
         L     4,T00024                I
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00023                J
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00025                K
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LH    15,C00078
         ST    15,T00025               K
         LA    1,P00094
         L     15,C00080
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00041
L00040   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         LA    1,P00085
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00041
L00042   DS    0H
L00043   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00041   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00095
         L     15,C00090
         BALR  14,15
         L     4,T00024                I
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00023                J
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     4,T00025                K
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LA    1,P00079
         L     15,C00080
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00045
L00044   DS    0H
         LA    1,P00096
         L     15,C00083
         BALR  14,15
         L     3,T00026                N
         LA    15,1
         ST    15,T00024               I
         S     3,C00081
         A     3,C00081
         LR    5,2
         AH    5,C00097
L00046   DS    0H
         C     3,C00098
         BC    2,L00047
L00048   DS    0H
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         BC    8,L00045
L00049   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00045   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00099
         L     15,C00090
         BALR  14,15
         L     4,T00026                N
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         AH    2,C00097
         LA    3,4
         LA    4,5
L00050   DS    0H
         C     4,C00098
         BC    2,L00051
L00052   DS    0H
         L     15,C00075
         BALR  14,15
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LE    0,C00100
         LCER  0,0
         STE   0,T00031                X
         LE    2,C00100
         LCER  2,2
         LE    0,C00100
         LCER  0,0
         STE   2,T00028                Z
         STE   0,T00028+4              Z
         LA    1,P00101
         L     15,C00102
         BALR  14,15
         LA    1,P00103
         L     15,C00080
         BALR  14,15
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         LA    1,P00104
         L     15,C00105
         BALR  14,15
         LA    1,P00106
         L     15,C00107
         BALR  14,15
         LA    1,P00108
         L     15,C00109
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00110
         SR    2,2
L00110   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00113
         SR    5,5
L00113   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00114
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00023                J
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00115
         L     15,C00071
         BALR  14,15
         LE    0,T00031                X
         STE   0,S00000+304
         LE    0,S00000+304
         STE   0,P00116+0
         LA    1,P00116
         L     15,C00117
         BALR  14,15
         LE    0,T00028                Z
         STE   0,S00000+304
         LE    0,T00028+4              Z
         STE   0,S00000+312
         LE    0,S00000+304
         STE   0,P00118+0
         LE    0,S00000+312
         STE   0,P00118+4
         LA    1,P00118
         L     15,C00119
         BALR  14,15
         LA    1,P00108
         L     15,C00090
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LH    15,C00078
         ST    15,T00024               I
         LA    1,P00103
         L     15,C00080
         BALR  14,15
         LR    2,15
         C     2,C00112
         BC    8,L00054
L00053   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00120
         SR    2,2
L00120   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00121
         SR    5,5
L00121   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   5,5
         BC    7,L00054
L00055   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00122
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00123
         L     15,C00080
         BALR  14,15
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00124
         SR    2,2
L00124   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00125
         SR    5,5
L00125   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00126
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LH    15,C00078
         ST    15,T00023               J
         LA    1,P00127
         L     15,C00128
         BALR  14,15
         LA    1,P00129
         L     15,C00130
         BALR  14,15
         L     15,C00131
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00132
         SR    2,2
L00132   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00133
         SR    5,5
L00133   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00134
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00023                J
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00135
         L     15,C00102
         BALR  14,15
         LA    1,P00136
         L     15,C00102
         BALR  14,15
         LH    15,C00078
         ST    15,T00025               K
         LA    1,P00137
         L     15,C00138
         BALR  14,15
         LR    2,15
         C     2,C00081
         BC    8,L00057
L00056   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         LA    1,P00085
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    2,15
         C     2,C00081
         BC    8,L00057
L00058   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00057   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00139
         L     15,C00090
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00023                J
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00025                K
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00140
         L     15,C00141
         BALR  14,15
         LA    15,8
         ST    15,T00030
         LA    1,P00142
         L     15,C00143
         BALR  14,15
         L     15,C00144
         BALR  14,15
         LA    1,P00140
         L     15,C00077
         BALR  14,15
         LA    1,P00145
         L     15,C00146
         BALR  14,15
         LA    1,P00147
         L     15,C00148
         BALR  14,15
         L     15,C00149
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00150
         SR    2,2
L00150   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00151
         SR    5,5
L00151   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00152
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00145
         L     15,C00146
         BALR  14,15
         LA    1,P00147
         L     15,C00148
         BALR  14,15
         L     15,C00149
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    2,1
         BC    8,L00153
         SR    2,2
L00153   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00154
         SR    5,5
L00154   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00155
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LA    1,P00103
         L     15,C00080
         BALR  14,15
         LR    2,15
         C     2,C00081
         BC    8,L00054
L00059   DS    0H
         LA    1,P00082
         L     15,C00083
         BALR  14,15
         LA    1,P00084
         L     15,C00083
         BALR  14,15
         L     15,C00086
         BALR  14,15
         LR    3,15
         C     3,C00081
         LA    6,1
         BC    8,L00156
         SR    6,6
L00156   DS    0H
         LCR   4,6
         LR    2,3
         X     2,C00111
         NR    2,4
         XR    2,3
         C     3,C00112
         LA    5,1
         BC    8,L00157
         SR    5,5
L00157   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   6,6
         BC    7,L00054
L00060   DS    0H
         LA    1,P00088
         L     15,C00071
         BALR  14,15
         LA    1,P00158
         L     15,C00090
         BALR  14,15
         LR    0,2
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00024                I
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     3,T00023                J
         LR    0,3
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         L     15,C00075
         BALR  14,15
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         B     L00064
L00047   DS    0H
         L     4,T00024                I
         SLL   4,2
         AR    4,5
         LR    0,4
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00083
         BALR  14,15
         L     4,T00024                I
         A     4,C00081
         ST    4,T00024                I
         AH    3,C00161
         B     L00046
L00051   DS    0H
         L     6,0(3,2)
         LR    0,6
         ST    0,P00091+0
         LA    1,P00091
         L     15,C00073
         BALR  14,15
         AH    4,C00161
         A     3,C00162
         B     L00050
L00054   DS    0H
         LA    1,P00087
         L     15,C00071
         BALR  14,15
         L     15,C00075
         BALR  14,15
L00061   DS    0H
L00062   DS    0H
L00063   DS    0H
L00064   DS    0H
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
T00023   DS    XL4
         DS    XL4
T00024   DS    XL4
         DS    XL4
T00025   DS    XL4
         DS    XL4
T00026   DS    XL4
         DS    XL4
T00027   DS    XL8
T00028   DS    XL12
         DS    XL4
T00029   DS    XL16
T00030   DS    XL20
         DS    XL4
T00031   DS    XL32
         DS    2D
P00070   DC    F'1'
         DC    A(Q00001)
P00072   DC    F'3'
P00074   DC    F'4'
P00076   DC    F'1'
P00079   DC    F'1'
         DC    F'0'
         DC    F'9'
P00082   DC    A(T00024)
P00084   DC    A(T00023)
P00085   DC    A(T00025)
P00087   DC    F'6'
         DC    A(Q00002)
P00088   DC    F'6'
         DC    A(Q00003)
P00089   DC    A(Q00004)
         DC    F'4'
P00091   DC    A(0)
P00092   DC    F'1'
         DC    A(Q00001)
         DC    F'9'
P00093   DC    A(Q00005)
         DC    F'4'
P00094   DC    F'1'
         DC    A(Q00006)
         DC    F'9'
P00095   DC    A(Q00007)
         DC    F'4'
P00096   DC    A(T00026)
P00099   DC    A(Q00008)
         DC    F'4'
P00101   DC    A(T00027)
         DC    F'4'
         DC    A(Q00009)
         DC    F'4'
P00103   DC    F'1'
         DC    F'0'
         DC    F'11'
P00104   DC    A(T00031)
P00106   DC    A(T00028)
P00108   DC    A(T00027)
         DC    F'4'
P00114   DC    A(Q00010)
         DC    F'4'
P00115   DC    F'6'
         DC    A(Q00011)
P00116   DC    A(0)
         DS    F
P00118   DC    A(0)
         DC    A(0)
P00122   DC    A(Q00012)
         DC    F'4'
P00123   DC    F'1'
         DC    A(Q00001)
         DC    F'11'
P00126   DC    A(Q00013)
         DC    F'4'
P00127   DC    F'1'
         DC    A(Q00014)
         DC    F'3'
         DC    F'1'
         DC    F'11'
P00129   DC    A(Q00015)
         DC    F'1'
         DC    F'1'
         DC    A(T00023)
         DC    F'4'
         DC    F'1'
P00134   DC    A(Q00016)
         DC    F'4'
P00135   DC    A(T00029)
         DC    F'5'
         DC    A(Q00017)
         DC    F'5'
P00136   DC    A(T00029+5)
         DC    F'5'
         DC    A(Q00018)
         DC    F'5'
P00137   DC    A(T00029)
         DC    F'5'
         DC    F'2'
         DC    A(Q00001)
         DC    F'9'
P00139   DC    A(Q00019)
         DC    F'4'
P00140   DC    F'2'
P00142   DC    A(T00030)
         DC    F'4'
P00145   DC    F'2'
         DC    F'11'
P00147   DC    A(T00024)
         DC    F'4'
P00152   DC    A(Q00020)
         DC    F'4'
P00155   DC    A(Q00021)
         DC    F'4'
P00158   DC    A(Q00022)
         DC    F'4'
P00159   DC    F'0'
         DS    XL4
C00069   DC    A(G00068)
C00071   DC    V(F77WRBEG)
C00073   DC    V(F77WRI)
C00075   DC    V(F77WREND)
C00077   DC    V(F77REWND)
C00080   DC    V(F77RDBEG)
C00081   DC    F'1'
C00083   DC    V(F77RDI)
C00086   DC    V(F77RDEND)
C00090   DC    V(F77WRA)
C00098   DC    F'0'
C00100   DC    X'41900000'
C00102   DC    V(F77STRCP)
C00105   DC    V(F77RDR)
C00107   DC    V(F77RDC)
C00109   DC    V(F77RDS)
C00111   DC    F'-1'
C00112   DC    F'2'
C00117   DC    V(F77WRR)
C00119   DC    V(F77WRC)
C00128   DC    V(F77NMLBG)
C00130   DC    V(F77NMLIT)
C00131   DC    V(F77NMLEN)
C00138   DC    V(F77RDBI)
C00141   DC    V(F77WUBEG)
C00143   DC    V(F77WU)
C00144   DC    V(F77WUEND)
C00146   DC    V(F77RUBEG)
C00148   DC    V(F77RU)
C00149   DC    V(F77RUEND)
C00160   DC    V(EXIT)
C00162   DC    F'4'
C00078   DC    H'-9'
C00097   DC    H'-4'
C00161   DC    H'-1'
Q00001   DC    C'(I5)'
Q00006   DC    C'(I5/I5/I5)'
Q00002   DC    C'('' >WRONG WAY'')'
Q00003   DC    C'('' >'',A4,6I5)'
Q00011   DC    C'('' >KEPT'',3F6.1,1X,A4)'
Q00004   DC    C'LIST'
Q00005   DC    C'REVT'
Q00007   DC    C'SLSH'
Q00008   DC    C'LOOP'
Q00009   DC    C'KEPT'
Q00010   DC    C'IOST'
Q00012   DC    C'STRT'
Q00013   DC    C'STRF'
Q00014   DC    C'GRP'
Q00015   DC    C'J'
Q00016   DC    C'NMLS'
Q00017   DC    C'    6'
Q00018   DC    C'    7'
Q00019   DC    C'INTF'
Q00020   DC    C'UNF1'
Q00021   DC    C'UNF2'
Q00022   DC    C'FULL'
G00068   CSECT
         DS    0D
         DC    X'FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7FFFFFFF7'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
