* main
F77MAIN  CSECT
         USING *,15
         B     L00113
         DC    AL1(7),CL7'F77MAIN'
L00113   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00114
L00115   DC    A(S00000)
L00114   L     15,L00115
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00077   DS    0H
         LH    15,C00116
         ST    15,T00068               N
         MVC   T00075(4),C00117        X
         LD    0,C00118
         LCDR  0,0
         STD   0,T00070                D
         LE    0,C00119
         LCER  0,0
         MVC   T00071(4),C00120        C
         STE   0,T00071+4              C
         LA    15,1
         ST    15,T00069               B
         LA    1,P00121
         L     15,C00122
         BALR  14,15
L00078   DS    0H
         LA    4,100
         LA    5,400
         LA    2,100
         LA    3,4
L00079   DS    0H
L00081   DS    0H
         ST    2,T00074-4(3)           K
         A     3,C00123
         BXLE  2,4,L00079
L00080   DS    0H
         MVC   T00073(4),C00124        Y
         MVC   T00073+4(4),C00125      Y
         MVC   T00073+8(4),C00126      Y
         LA    1,P00127
         L     15,C00128
         BALR  14,15
         LA    1,P00129
         L     15,C00130
         BALR  14,15
         LA    1,P00131
         L     15,C00130
         BALR  14,15
         LA    1,P00132
         L     15,C00130
         BALR  14,15
         LA    1,P00133
         L     15,C00130
         BALR  14,15
         LA    1,P00134
         L     15,C00130
         BALR  14,15
         LA    1,P00135
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00138
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00140
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LA    1,P00142
         L     15,C00143
         BALR  14,15
L00082   DS    0H
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LR    2,15
         C     2,C00146
         BC    8,L00084
L00083   DS    0H
         LA    1,P00147
         L     15,C00148
         BALR  14,15
         L     15,C00149
         BALR  14,15
         LR    2,15
         C     2,C00146
         BC    8,L00084
L00085   DS    0H
         LA    1,P00150
         L     15,C00151
         BALR  14,15
         LA    1,P00147
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         B     L00082
L00084   DS    0H
         LA    1,P00142
         L     15,C00143
         BALR  14,15
         LA    1,P00154
         L     15,C00155
         BALR  14,15
         LA    1,P00156
         L     15,C00128
         BALR  14,15
         LA    1,P00157
         L     15,C00130
         BALR  14,15
         LA    1,P00158
         L     15,C00130
         BALR  14,15
         LA    1,P00159
         L     15,C00130
         BALR  14,15
         LA    1,P00160
         L     15,C00130
         BALR  14,15
         LA    1,P00161
         L     15,C00130
         BALR  14,15
         LA    1,P00162
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00163
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00164
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LA    1,P00165
         L     15,C00151
         BALR  14,15
         L     3,T00068                N
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         LE    0,T00075                X
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         LD    0,T00070                D
         STD   0,S00000+392
         LD    0,S00000+392
         STD   0,P00170+0
         LA    1,P00170
         L     15,C00171
         BALR  14,15
         LE    0,T00071                C
         STE   0,S00000+392
         LE    0,T00071+4              C
         STE   0,S00000+400
         LE    0,S00000+392
         STE   0,P00170+0
         LE    0,S00000+400
         STE   0,P00170+4
         LA    1,P00170
         L     15,C00172
         BALR  14,15
         L     3,T00069                B
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00173
         BALR  14,15
         LA    1,P00174
         L     15,C00152
         BALR  14,15
         LA    2,4
         LA    3,4
L00086   DS    0H
         C     3,C00175
         BC    2,L00087
L00088   DS    0H
         LA    2,4
         LA    3,3
L00089   DS    0H
         C     3,C00175
         BC    2,L00090
L00091   DS    0H
         L     15,C00153
         BALR  14,15
         LA    1,P00176
         L     15,C00151
         BALR  14,15
         LA    1,P00177
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         LA    1,P00176
         L     15,C00151
         BALR  14,15
         LA    1,P00178
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         LA    1,P00176
         L     15,C00151
         BALR  14,15
         LA    1,P00179
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         LA    1,P00176
         L     15,C00151
         BALR  14,15
         LA    1,P00180
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         LA    1,P00181
         L     15,C00143
         BALR  14,15
         LA    1,P00182
         L     15,C00128
         BALR  14,15
         LA    1,P00183
         L     15,C00130
         BALR  14,15
         LA    1,P00184
         L     15,C00130
         BALR  14,15
         LA    1,P00185
         L     15,C00130
         BALR  14,15
         LA    1,P00186
         L     15,C00130
         BALR  14,15
         LA    1,P00187
         L     15,C00130
         BALR  14,15
         LA    1,P00188
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00189
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00190
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LA    1,P00165
         L     15,C00151
         BALR  14,15
         L     3,T00068                N
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         LE    0,T00075                X
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         LD    0,T00070                D
         STD   0,S00000+392
         LD    0,S00000+392
         STD   0,P00170+0
         LA    1,P00170
         L     15,C00171
         BALR  14,15
         LE    0,T00071                C
         STE   0,S00000+392
         LE    0,T00071+4              C
         STE   0,S00000+400
         LE    0,S00000+392
         STE   0,P00170+0
         LE    0,S00000+400
         STE   0,P00170+4
         LA    1,P00170
         L     15,C00172
         BALR  14,15
         L     3,T00069                B
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00173
         BALR  14,15
         LA    1,P00174
         L     15,C00152
         BALR  14,15
         LA    2,4
         LA    3,4
L00092   DS    0H
         C     3,C00175
         BC    2,L00093
L00094   DS    0H
         LA    2,4
         LA    3,3
L00095   DS    0H
         C     3,C00175
         BC    2,L00096
L00097   DS    0H
         L     15,C00153
         BALR  14,15
         LA    1,P00191
         L     15,C00128
         BALR  14,15
         LA    1,P00192
         L     15,C00130
         BALR  14,15
         LA    1,P00193
         L     15,C00130
         BALR  14,15
         LA    1,P00194
         L     15,C00130
         BALR  14,15
         LA    1,P00195
         L     15,C00130
         BALR  14,15
         LA    1,P00196
         L     15,C00130
         BALR  14,15
         LA    1,P00197
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00198
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00199
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LA    1,P00165
         L     15,C00151
         BALR  14,15
         L     3,T00068                N
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         LE    0,T00075                X
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         LD    0,T00070                D
         STD   0,S00000+392
         LD    0,S00000+392
         STD   0,P00170+0
         LA    1,P00170
         L     15,C00171
         BALR  14,15
         LE    0,T00071                C
         STE   0,S00000+392
         LE    0,T00071+4              C
         STE   0,S00000+400
         LE    0,S00000+392
         STE   0,P00170+0
         LE    0,S00000+400
         STE   0,P00170+4
         LA    1,P00170
         L     15,C00172
         BALR  14,15
         L     3,T00069                B
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00173
         BALR  14,15
         LA    1,P00174
         L     15,C00152
         BALR  14,15
         LA    2,4
         LA    3,4
L00098   DS    0H
         C     3,C00175
         BC    2,L00099
L00100   DS    0H
         LA    2,4
         LA    3,3
L00101   DS    0H
         C     3,C00175
         BC    2,L00102
L00103   DS    0H
         L     15,C00153
         BALR  14,15
         LA    1,P00200
         L     15,C00128
         BALR  14,15
         LA    1,P00201
         L     15,C00130
         BALR  14,15
         LA    1,P00202
         L     15,C00130
         BALR  14,15
         LA    1,P00203
         L     15,C00130
         BALR  14,15
         LA    1,P00204
         L     15,C00130
         BALR  14,15
         LA    1,P00205
         L     15,C00130
         BALR  14,15
         LA    1,P00206
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00207
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00208
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LR    2,15
         C     2,C00146
         BC    8,L00105
L00104   DS    0H
         LA    1,P00209
         L     15,C00151
         BALR  14,15
         LA    1,P00210
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
L00106   DS    0H
         LA    1,P00211
         L     15,C00151
         BALR  14,15
         LA    1,P00212
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         LA    1,P00213
         L     15,C00143
         BALR  14,15
         LA    1,P00214
         L     15,C00128
         BALR  14,15
         LA    1,P00215
         L     15,C00130
         BALR  14,15
         LA    1,P00216
         L     15,C00130
         BALR  14,15
         LA    1,P00217
         L     15,C00130
         BALR  14,15
         LA    1,P00218
         L     15,C00130
         BALR  14,15
         LA    1,P00219
         L     15,C00130
         BALR  14,15
         LA    1,P00220
         L     15,C00130
         BALR  14,15
         LA    1,P00136
         L     15,C00137
         BALR  14,15
         LA    1,P00221
         L     15,C00130
         BALR  14,15
         LA    1,P00139
         L     15,C00137
         BALR  14,15
         LA    1,P00222
         L     15,C00130
         BALR  14,15
         L     15,C00141
         BALR  14,15
         LR    3,15
         C     3,C00146
         LA    2,1
         BC    8,L00223
         SR    2,2
L00223   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00224
         NR    2,4
         XR    2,3
         C     3,C00225
         LA    5,1
         BC    8,L00226
         SR    5,5
L00226   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00227
         L     15,C00151
         BALR  14,15
         LR    0,2
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         L     3,T00068                N
         LR    0,3
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         L     15,C00153
         BALR  14,15
L00107   DS    0H
L00108   DS    0H
L00109   DS    0H
L00110   DS    0H
L00111   DS    0H
         B     L00112
L00087   DS    0H
         L     5,T00074-4(2)
         LR    0,5
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00086
L00090   DS    0H
         LE    0,T00073-4(2)
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00089
L00093   DS    0H
         L     5,T00074-4(2)
         LR    0,5
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00092
L00096   DS    0H
         LE    0,T00073-4(2)
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00095
L00099   DS    0H
         L     5,T00074-4(2)
         LR    0,5
         ST    0,P00166+0
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00098
L00102   DS    0H
         LE    0,T00073-4(2)
         STE   0,S00000+392
         LE    0,S00000+392
         STE   0,P00168+0
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         AH    3,C00228
         A     2,C00123
         B     L00101
L00105   DS    0H
         LA    1,P00209
         L     15,C00151
         BALR  14,15
         LA    1,P00229
         L     15,C00152
         BALR  14,15
         L     15,C00153
         BALR  14,15
         B     L00106
L00112   DS    0H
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
T00068   DS    XL8
T00069   DS    XL8
T00070   DS    XL12
         DS    XL4
T00071   DS    XL12
         DS    XL4
T00072   DS    XL12
         DS    XL4
T00073   DS    XL16
T00074   DS    XL20
         DS    XL4
T00075   DS    XL24
T00076   DS    XL84
         DS    XL4
         DS    2D
P00121   DC    A(T00072)
         DC    F'6'
         DC    A(Q00001)
         DC    F'5'
P00127   DC    F'31'
         DC    A(Q00002)
         DC    F'3'
         DC    F'0'
         DC    F'0'
P00129   DC    A(Q00003)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00131   DC    A(Q00004)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00132   DC    A(Q00005)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00133   DC    A(Q00006)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00134   DC    A(Q00007)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00135   DC    A(Q00008)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00136   DC    F'1'
         DC    F'4'
P00138   DC    A(Q00009)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00139   DC    F'1'
         DC    F'3'
P00140   DC    A(Q00010)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00142   DC    F'31'
P00144   DC    F'31'
         DC    A(Q00011)
         DC    F'9'
P00147   DC    A(T00076)
         DC    F'80'
P00150   DC    F'6'
         DC    A(Q00012)
P00154   DC    A(T00068)
         DC    A(T00075)
         DC    A(T00070)
         DC    A(T00071)
         DC    A(T00069)
         DC    A(T00072)
         DC    A(T00074)
         DC    A(T00073)
         DC    XL1'80',FL3'6'
P00156   DC    F'31'
         DC    A(Q00013)
         DC    F'3'
         DC    F'1'
         DC    F'0'
P00157   DC    A(Q00014)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00158   DC    A(Q00015)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00159   DC    A(Q00016)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00160   DC    A(Q00017)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00161   DC    A(Q00018)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00162   DC    A(Q00019)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00163   DC    A(Q00020)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00164   DC    A(Q00021)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00165   DC    F'6'
         DC    A(Q00022)
P00166   DC    A(0)
P00168   DC    A(0)
         DS    F
P00170   DC    A(0)
         DC    A(0)
P00174   DC    A(T00072)
         DC    F'6'
P00176   DC    F'9'
         DC    A(Q00011)
P00177   DC    A(Q00023)
         DC    F'30'
P00178   DC    A(Q00024)
         DC    F'34'
P00179   DC    A(Q00025)
         DC    F'17'
P00180   DC    A(Q00026)
         DC    F'23'
P00181   DC    F'9'
P00182   DC    F'9'
         DC    A(Q00027)
         DC    F'3'
         DC    F'1'
         DC    F'0'
P00183   DC    A(Q00028)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00184   DC    A(Q00029)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00185   DC    A(Q00030)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00186   DC    A(Q00031)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00187   DC    A(Q00032)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00188   DC    A(Q00033)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00189   DC    A(Q00034)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00190   DC    A(Q00035)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00191   DC    F'9'
         DC    A(Q00036)
         DC    F'3'
         DC    F'1'
         DC    F'0'
P00192   DC    A(Q00037)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00193   DC    A(Q00038)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00194   DC    A(Q00039)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00195   DC    A(Q00040)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00196   DC    A(Q00041)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00197   DC    A(Q00042)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00198   DC    A(Q00043)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00199   DC    A(Q00044)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00200   DC    F'9'
         DC    A(Q00045)
         DC    F'3'
         DC    F'1'
         DC    F'9'
P00201   DC    A(Q00046)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00202   DC    A(Q00047)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00203   DC    A(Q00048)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00204   DC    A(Q00049)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00205   DC    A(Q00050)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00206   DC    A(Q00051)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00207   DC    A(Q00052)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00208   DC    A(Q00053)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00209   DC    F'6'
         DC    A(Q00054)
P00210   DC    A(Q00055)
         DC    F'6'
P00211   DC    F'10'
         DC    A(Q00011)
P00212   DC    A(Q00057)
         DC    F'21'
P00213   DC    F'10'
P00214   DC    F'10'
         DC    A(Q00058)
         DC    F'3'
         DC    F'1'
         DC    F'11'
P00215   DC    A(Q00059)
         DC    F'1'
         DC    F'1'
         DC    A(T00068)
         DC    F'4'
         DC    F'1'
P00216   DC    A(Q00060)
         DC    F'1'
         DC    F'2'
         DC    A(T00075)
         DC    F'4'
         DC    F'1'
P00217   DC    A(Q00061)
         DC    F'1'
         DC    F'3'
         DC    A(T00070)
         DC    F'8'
         DC    F'1'
P00218   DC    A(Q00062)
         DC    F'1'
         DC    F'4'
         DC    A(T00071)
         DC    F'8'
         DC    F'1'
P00219   DC    A(Q00063)
         DC    F'1'
         DC    F'6'
         DC    A(T00069)
         DC    F'4'
         DC    F'1'
P00220   DC    A(Q00064)
         DC    F'1'
         DC    F'7'
         DC    A(T00072)
         DC    F'6'
         DC    F'1'
P00221   DC    A(Q00065)
         DC    F'1'
         DC    F'1'
         DC    A(T00074)
         DC    F'4'
         DC    F'4'
P00222   DC    A(Q00066)
         DC    F'1'
         DC    F'2'
         DC    A(T00073)
         DC    F'4'
         DC    F'3'
P00227   DC    F'6'
         DC    A(Q00067)
P00229   DC    A(Q00056)
         DC    F'3'
C00118   DC    X'4419640000000000'
C00117   DC    X'40400000'
C00119   DC    X'40C00000'
C00120   DC    X'41200000'
C00122   DC    V(F77STRCP)
C00123   DC    F'4'
C00124   DC    X'3E418937'
C00125   DC    X'472625A0'
C00126   DC    X'00000000'
C00128   DC    V(F77NMLBG)
C00130   DC    V(F77NMLIT)
C00137   DC    V(F77NMLDM)
C00141   DC    V(F77NMLEN)
C00143   DC    V(F77REWND)
C00145   DC    V(F77RDBEG)
C00146   DC    F'1'
C00148   DC    V(F77RDS)
C00149   DC    V(F77RDEND)
C00151   DC    V(F77WRBEG)
C00152   DC    V(F77WRA)
C00153   DC    V(F77WREND)
C00155   DC    V(CLEAR)
C00167   DC    V(F77WRI)
C00169   DC    V(F77WRR)
C00171   DC    V(F77WRD)
C00172   DC    V(F77WRC)
C00173   DC    V(F77WRL)
C00175   DC    F'0'
C00224   DC    F'-1'
C00225   DC    F'2'
C00116   DC    H'-31'
C00228   DC    H'-1'
Q00011   DC    C'(A)'
Q00012   DC    C'('' >|'',A,''|'')'
Q00022   DC    C'('' >'',I4,F7.2,F10.4,2F6.2,L2,1X,A,4I5,'
         DC    C'3E11.3)'
Q00054   DC    C'('' >'',A)'
Q00067   DC    C'('' >IOSTAT'',I3,I4)'
Q00001   DC    C'OAK''S'
Q00002   DC    C'SET'
Q00003   DC    C'N'
Q00004   DC    C'X'
Q00005   DC    C'D'
Q00006   DC    C'C'
Q00007   DC    C'B'
Q00008   DC    C'T'
Q00009   DC    C'K'
Q00010   DC    C'Y'
Q00013   DC    C'SET'
Q00014   DC    C'N'
Q00015   DC    C'X'
Q00016   DC    C'D'
Q00017   DC    C'C'
Q00018   DC    C'B'
Q00019   DC    C'T'
Q00020   DC    C'K'
Q00021   DC    C'Y'
Q00023   DC    C' &&SET N=5, K(3)=33, B=.FALSE.,'
Q00024   DC    C'  Y=2*1.5, T=''FIR''''S'', D=1D-3 &&END'
Q00025   DC    C' &&OTHER N=99 &&END'
Q00026   DC    C' $SET X=7, K=2*,-8 $END'
Q00027   DC    C'SET'
Q00028   DC    C'N'
Q00029   DC    C'X'
Q00030   DC    C'D'
Q00031   DC    C'C'
Q00032   DC    C'B'
Q00033   DC    C'T'
Q00034   DC    C'K'
Q00035   DC    C'Y'
Q00036   DC    C'SET'
Q00037   DC    C'N'
Q00038   DC    C'X'
Q00039   DC    C'D'
Q00040   DC    C'C'
Q00041   DC    C'B'
Q00042   DC    C'T'
Q00043   DC    C'K'
Q00044   DC    C'Y'
Q00045   DC    C'SET'
Q00046   DC    C'N'
Q00047   DC    C'X'
Q00048   DC    C'D'
Q00049   DC    C'C'
Q00050   DC    C'B'
Q00051   DC    C'T'
Q00052   DC    C'K'
Q00053   DC    C'Y'
Q00055   DC    C'NO END'
Q00056   DC    C'END'
Q00057   DC    C' &&SET N=1, ELM=2 &&END'
Q00058   DC    C'SET'
Q00059   DC    C'N'
Q00060   DC    C'X'
Q00061   DC    C'D'
Q00062   DC    C'C'
Q00063   DC    C'B'
Q00064   DC    C'T'
Q00065   DC    C'K'
Q00066   DC    C'Y'
* CLEAR
CLEAR    CSECT
         USING *,15
         B     L00242
         DC    AL1(5),CL7'CLEAR'
L00242   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00243
L00244   DC    A(S00230)
L00243   L     15,L00244
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00230,13
         ST    1,S00230+72
L00232   DS    0H
         L     10,0(,1)
         L     9,4(,1)
         L     8,8(,1)
         L     7,12(,1)
         L     4,16(,1)
         L     6,20(,1)
         L     3,24(,1)
         L     2,28(,1)
         L     5,32(,1)
         LA    5,0(,5)
         LA    15,0
         ST    15,0(,10)
         MVC   0(4,9),C00245
         MVC   0(8,8),C00246
         MVC   0(4,7),C00245
         MVC   4(4,7),C00245
         LA    15,0
         ST    15,0(,4)
         LR    0,6
         ST    0,P00247+0
         LR    0,5
         ST    0,P00247+4
         LA    1,P00247
         L     15,C00248
         BALR  14,15
L00233   DS    0H
         AH    3,C00249
         LA    6,4
         LA    7,16
         LA    4,4
L00234   DS    0H
L00236   DS    0H
         LA    15,0
         ST    15,0(4,3)
         BXLE  4,6,L00234
L00235   DS    0H
L00237   DS    0H
         AH    2,C00249
         LE    0,C00245
         LA    4,4
         LA    5,12
         LA    3,4
L00238   DS    0H
L00240   DS    0H
         STE   0,0(3,2)
         BXLE  3,4,L00238
L00239   DS    0H
         LA    0,0
L00241   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00230   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00247   DC    A(0)
         DC    A(0)
         DC    A(Q00231)
         DC    F'1'
C00246   DC    X'0000000000000000'
C00245   DC    X'00000000'
C00248   DC    V(F77STRCP)
C00249   DC    H'-4'
Q00231   DC    C' '
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
