* main
F77MAIN  CSECT
         USING *,15
         B     L00092
         DC    AL1(7),CL7'F77MAIN'
L00092   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00093
L00094   DC    A(S00000)
L00093   L     15,L00094
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00060   DS    0H
         LA    15,0
         ST    15,T00049               NBAD
         LA    1,P00095
         L     15,C00096
         BALR  14,15
L00061   DS    0H
         LA    6,100
         LA    7,500
         LA    2,100
         LA    3,10
         LA    4,1
L00062   DS    0H
         LR    0,4
         ST    0,P00097+0
         LA    1,P00097
         L     15,C00098
         BALR  14,15
         LA    1,P00099
         L     15,C00100
         BALR  14,15
         ST    4,T00050
         LA    1,P00101
         L     15,C00102
         BALR  14,15
         ST    3,T00044
         LA    1,P00103
         L     15,C00102
         BALR  14,15
         ST    2,T00045
         LA    1,P00104
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
L00064   DS    0H
         A     4,C00106
         A     3,C00107
         BXLE  2,6,L00062
L00063   DS    0H
         LA    1,P00108
         L     15,C00098
         BALR  14,15
         LA    1,P00099
         L     15,C00100
         BALR  14,15
         LA    15,9
         ST    15,T00026
         LA    1,P00109
         L     15,C00102
         BALR  14,15
         LA    15,90
         ST    15,T00027
         LA    1,P00110
         L     15,C00102
         BALR  14,15
         LA    15,900
         ST    15,T00028
         LA    1,P00111
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
         LA    1,P00112
         L     15,C00098
         BALR  14,15
         LA    1,P00099
         L     15,C00100
         BALR  14,15
         LH    15,C00113
         ST    15,T00029
         LA    1,P00114
         L     15,C00102
         BALR  14,15
         LH    15,C00115
         ST    15,T00030
         LA    1,P00116
         L     15,C00102
         BALR  14,15
         LH    15,C00117
         ST    15,T00031
         LA    1,P00118
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
         LA    1,P00108
         L     15,C00098
         BALR  14,15
         LA    1,P00119
         L     15,C00120
         BALR  14,15
         LA    2,4
         LA    3,3
L00065   DS    0H
         C     3,C00121
         BC    2,L00066
L00067   DS    0H
         L     15,C00122
         BALR  14,15
         L     3,T00058                IV
         C     3,C00123
         LA    2,1
         BC    8,L00124
         SR    2,2
L00124   DS    0H
         L     4,T00058+8              IV
         C     4,C00125
         LA    3,1
         BC    8,L00126
         SR    3,3
L00126   DS    0H
         NR    2,3
         ST    2,T00052
         LA    1,P00127
         L     15,C00128
         BALR  14,15
         LA    1,P00112
         L     15,C00098
         BALR  14,15
         LA    1,P00119
         L     15,C00120
         BALR  14,15
         LA    2,4
         LA    3,3
L00068   DS    0H
         C     3,C00121
         BC    2,L00069
L00070   DS    0H
         L     15,C00122
         BALR  14,15
         L     3,T00058                IV
         C     3,C00129
         LA    2,1
         BC    8,L00130
         SR    2,2
L00130   DS    0H
         L     4,T00058+4              IV
         C     4,C00131
         LA    3,1
         BC    8,L00132
         SR    3,3
L00132   DS    0H
         NR    2,3
         ST    2,T00053
         LA    1,P00133
         L     15,C00128
         BALR  14,15
         LA    1,P00134
         L     15,C00098
         BALR  14,15
         LA    1,P00119
         L     15,C00120
         BALR  14,15
         LA    2,4
         LA    3,3
L00071   DS    0H
         C     3,C00121
         BC    2,L00072
L00073   DS    0H
         L     15,C00122
         BALR  14,15
         L     3,T00058+4              IV
         C     3,C00135
         LA    2,1
         BC    8,L00136
         SR    2,2
L00136   DS    0H
         ST    2,T00054
         LA    1,P00137
         L     15,C00128
         BALR  14,15
         LA    1,P00138
         L     15,C00139
         BALR  14,15
         LA    1,P00140
         L     15,C00141
         BALR  14,15
         L     3,T00048                N
         C     3,C00142
         LA    2,1
         BC    8,L00143
         SR    2,2
L00143   DS    0H
         ST    2,T00032
         LA    1,P00144
         L     15,C00128
         BALR  14,15
         LA    1,P00138
         L     15,C00145
         BALR  14,15
         LA    1,P00146
         L     15,C00096
         BALR  14,15
         LA    1,P00147
         L     15,C00098
         BALR  14,15
         LA    1,P00119
         L     15,C00120
         BALR  14,15
         LA    2,4
         LA    3,3
L00074   DS    0H
         C     3,C00121
         BC    2,L00075
L00076   DS    0H
         L     15,C00122
         BALR  14,15
         L     3,T00058+8              IV
         C     3,C00148
         LA    2,1
         BC    8,L00149
         SR    2,2
L00149   DS    0H
         ST    2,T00055
         LA    1,P00150
         L     15,C00128
         BALR  14,15
         LA    1,P00108
         L     15,C00098
         BALR  14,15
         LA    1,P00119
         L     15,C00120
         BALR  14,15
         LA    2,4
         LA    3,3
L00077   DS    0H
         C     3,C00121
         BC    2,L00078
L00079   DS    0H
         L     15,C00122
         BALR  14,15
         L     3,T00058+4              IV
         C     3,C00151
         LA    2,1
         BC    8,L00152
         SR    2,2
L00152   DS    0H
         ST    2,T00056
         LA    1,P00153
         L     15,C00128
         BALR  14,15
         LA    1,P00138
         L     15,C00145
         BALR  14,15
         LA    1,P00154
         L     15,C00096
         BALR  14,15
         LA    1,P00155
         L     15,C00098
         BALR  14,15
         LA    1,P00156
         L     15,C00157
         BALR  14,15
         LA    1,P00158
         L     15,C00159
         BALR  14,15
         LA    1,P00160
         L     15,C00159
         BALR  14,15
         L     15,C00161
         BALR  14,15
L00080   DS    0H
         LA    1,P00147
         L     15,C00098
         BALR  14,15
         LA    1,P00156
         L     15,C00157
         BALR  14,15
         LA    1,P00162
         L     15,C00159
         BALR  14,15
         L     15,C00161
         BALR  14,15
         LA    1,P00112
         L     15,C00098
         BALR  14,15
         LA    1,P00163
         L     15,C00164
         BALR  14,15
         LA    1,P00165
         L     15,C00166
         BALR  14,15
         L     15,C00167
         BALR  14,15
L00081   DS    0H
         LA    1,P00168
         L     15,C00169
         BALR  14,15
         LR    3,15
         C     3,C00121
         LA    2,1
         BC    8,L00170
         SR    2,2
L00170   DS    0H
         ST    2,T00033
         LA    1,P00171
         L     15,C00128
         BALR  14,15
         LA    4,1
         LR    0,4
         ST    0,P00097+0
         LA    1,P00097
         L     15,C00098
         BALR  14,15
         LA    1,P00163
         L     15,C00164
         BALR  14,15
         LA    1,P00165
         L     15,C00166
         BALR  14,15
         L     15,C00167
         BALR  14,15
         LA    1,P00172
         L     15,C00169
         BALR  14,15
         LR    3,15
         C     3,C00121
         LA    2,1
         BC    8,L00173
         SR    2,2
L00173   DS    0H
         ST    2,T00034
         LA    1,P00174
         L     15,C00128
         BALR  14,15
         LA    1,P00175
         L     15,C00139
         BALR  14,15
         LA    1,P00140
         L     15,C00141
         BALR  14,15
         L     3,T00048                N
         C     3,C00176
         LA    2,1
         BC    8,L00177
         SR    2,2
L00177   DS    0H
         ST    2,T00035
         LA    1,P00178
         L     15,C00128
         BALR  14,15
         LA    1,P00175
         L     15,C00145
         BALR  14,15
L00082   DS    0H
         LA    5,6
         LR    2,4
L00083   DS    0H
         LA    1,P00179
         L     15,C00100
         BALR  14,15
         ST    2,T00051
         LA    1,P00180
         L     15,C00102
         BALR  14,15
         LR    1,2
         MR    0,2
         LR    3,1
         ST    3,T00046
         LA    1,P00181
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
L00085   DS    0H
         BXLE  2,4,L00083
L00084   DS    0H
         LA    1,P00179
         L     15,C00182
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         LA    1,P00186
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         LA    1,P00186
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         L     3,T00057                J
         C     3,C00176
         LA    2,1
         BC    8,L00187
         SR    2,2
L00187   DS    0H
         L     4,T00047                K
         C     4,C00188
         LA    3,1
         BC    8,L00189
         SR    3,3
L00189   DS    0H
         NR    2,3
         ST    2,T00036
         LA    1,P00190
         L     15,C00128
         BALR  14,15
         LA    1,P00179
         L     15,C00191
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         LA    1,P00186
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         L     3,T00057                J
         C     3,C00176
         LA    2,1
         BC    8,L00192
         SR    2,2
L00192   DS    0H
         ST    2,T00037
         LA    1,P00193
         L     15,C00128
         BALR  14,15
         LA    1,P00179
         L     15,C00191
         BALR  14,15
         LA    1,P00179
         L     15,C00100
         BALR  14,15
         LA    15,20
         ST    15,T00038
         LA    1,P00194
         L     15,C00102
         BALR  14,15
         LA    15,400
         ST    15,T00039
         LA    1,P00195
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
         LA    1,P00179
         L     15,C00196
         BALR  14,15
         LA    1,P00179
         L     15,C00182
         BALR  14,15
         LA    15,0
         ST    15,T00048               N
L00086   DS    0H
         LA    1,P00197
         L     15,C00120
         BALR  14,15
         LR    2,15
         C     2,C00106
         BC    8,L00088
L00087   DS    0H
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         LA    1,P00186
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         LR    2,15
         C     2,C00106
         BC    8,L00088
L00089   DS    0H
         L     2,T00048                N
         A     2,C00106
         ST    2,T00048                N
         B     L00086
L00066   DS    0H
         LR    4,2
         AH    4,C00198
         LA    5,T00058
         AR    5,4
         LR    0,5
         ST    0,P00199+0
         LA    1,P00199
         L     15,C00185
         BALR  14,15
         AH    3,C00200
         A     2,C00188
         B     L00065
L00069   DS    0H
         LR    4,2
         AH    4,C00198
         LA    5,T00058
         AR    5,4
         LR    0,5
         ST    0,P00199+0
         LA    1,P00199
         L     15,C00185
         BALR  14,15
         AH    3,C00200
         A     2,C00188
         B     L00068
L00072   DS    0H
         LR    4,2
         AH    4,C00198
         LA    5,T00058
         AR    5,4
         LR    0,5
         ST    0,P00199+0
         LA    1,P00199
         L     15,C00185
         BALR  14,15
         AH    3,C00200
         A     2,C00188
         B     L00071
L00075   DS    0H
         LR    4,2
         AH    4,C00198
         LA    5,T00058
         AR    5,4
         LR    0,5
         ST    0,P00199+0
         LA    1,P00199
         L     15,C00185
         BALR  14,15
         AH    3,C00200
         A     2,C00188
         B     L00074
L00078   DS    0H
         LR    4,2
         AH    4,C00198
         LA    5,T00058
         AR    5,4
         LR    0,5
         ST    0,P00199+0
         LA    1,P00199
         L     15,C00185
         BALR  14,15
         AH    3,C00200
         A     2,C00188
         B     L00077
L00088   DS    0H
         L     3,T00048                N
         C     3,C00176
         LA    2,1
         BC    8,L00201
         SR    2,2
L00201   DS    0H
         L     4,T00057                J
         C     4,C00202
         LA    3,1
         BC    8,L00203
         SR    3,3
L00203   DS    0H
         NR    2,3
         ST    2,T00040
         LA    1,P00204
         L     15,C00128
         BALR  14,15
         LA    1,P00179
         L     15,C00191
         BALR  14,15
         LA    1,P00179
         L     15,C00100
         BALR  14,15
         LA    15,3
         ST    15,T00041
         LA    1,P00205
         L     15,C00102
         BALR  14,15
         LA    15,9
         ST    15,T00042
         LA    1,P00206
         L     15,C00102
         BALR  14,15
         L     15,C00105
         BALR  14,15
         LA    1,P00179
         L     15,C00196
         BALR  14,15
         LA    1,P00179
         L     15,C00182
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         LA    1,P00183
         L     15,C00120
         BALR  14,15
         LA    1,P00184
         L     15,C00185
         BALR  14,15
         LA    1,P00186
         L     15,C00185
         BALR  14,15
         L     15,C00122
         BALR  14,15
         L     3,T00057                J
         C     3,C00207
         LA    2,1
         BC    8,L00208
         SR    2,2
L00208   DS    0H
         L     4,T00047                K
         C     4,C00123
         LA    3,1
         BC    8,L00209
         SR    3,3
L00209   DS    0H
         NR    2,3
         ST    2,T00043
         LA    1,P00210
         L     15,C00128
         BALR  14,15
         LA    1,P00211
         L     15,C00157
         BALR  14,15
         L     3,T00049                NBAD
         LR    0,3
         ST    0,P00097+0
         LA    1,P00097
         L     15,C00212
         BALR  14,15
         L     15,C00161
         BALR  14,15
L00090   DS    0H
L00091   DS    0H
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
T00026   DS    XL4
         DS    XL4
T00027   DS    XL4
         DS    XL4
T00028   DS    XL4
         DS    XL4
T00029   DS    XL4
         DS    XL4
T00030   DS    XL4
         DS    XL4
T00031   DS    XL4
         DS    XL4
T00032   DS    XL4
         DS    XL4
T00033   DS    XL4
         DS    XL4
T00034   DS    XL4
         DS    XL4
T00035   DS    XL4
         DS    XL4
T00036   DS    XL4
         DS    XL4
T00037   DS    XL4
         DS    XL4
T00038   DS    XL4
         DS    XL4
T00039   DS    XL4
         DS    XL4
T00040   DS    XL4
         DS    XL4
T00041   DS    XL4
         DS    XL4
T00042   DS    XL4
         DS    XL4
T00043   DS    XL4
         DS    XL4
T00044   DS    XL4
         DS    XL4
T00045   DS    XL4
         DS    XL4
T00046   DS    XL4
         DS    XL4
T00047   DS    XL8
T00048   DS    XL8
T00049   DS    XL8
T00050   DS    XL8
T00051   DS    XL8
T00052   DS    XL12
         DS    XL4
T00053   DS    XL12
         DS    XL4
T00054   DS    XL12
         DS    XL4
T00055   DS    XL12
         DS    XL4
T00056   DS    XL12
         DS    XL4
T00057   DS    XL16
T00058   DS    XL16
T00059   DS    XL24
P00095   DC    F'21'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    A(Q00001)
         DC    F'6'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'12'
         DC    F'0'
P00097   DC    A(0)
P00099   DC    F'21'
P00101   DC    A(T00050)
         DC    F'4'
P00103   DC    A(T00044)
         DC    F'4'
P00104   DC    A(T00045)
         DC    F'4'
P00108   DC    F'9'
P00109   DC    A(T00026)
         DC    F'4'
P00110   DC    A(T00027)
         DC    F'4'
P00111   DC    A(T00028)
         DC    F'4'
P00112   DC    F'3'
P00114   DC    A(T00029)
         DC    F'4'
P00116   DC    A(T00030)
         DC    F'4'
P00118   DC    A(T00031)
         DC    F'4'
P00119   DC    F'21'
         DC    F'0'
P00127   DC    A(Q00002)
         DC    A(T00052)
         DC    A(T00049)
         DC    XL1'80',FL3'13'
P00133   DC    A(Q00003)
         DC    A(T00053)
         DC    A(T00049)
         DC    XL1'80',FL3'12'
P00134   DC    F'5'
P00137   DC    A(Q00004)
         DC    A(T00054)
         DC    A(T00049)
         DC    XL1'80',FL3'13'
P00138   DC    F'21'
         DC    F'0'
         DC    F'0'
P00140   DC    F'13'
         DC    A(T00048)
         DC    F'0'
P00144   DC    A(Q00005)
         DC    A(T00032)
         DC    A(T00049)
         DC    XL1'80',FL3'12'
P00146   DC    F'21'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    A(Q00006)
         DC    F'6'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'12'
         DC    F'0'
P00147   DC    F'1'
P00150   DC    A(Q00007)
         DC    A(T00055)
         DC    A(T00049)
         DC    XL1'80',FL3'11'
P00153   DC    A(Q00008)
         DC    A(T00056)
         DC    A(T00049)
         DC    XL1'80',FL3'15'
P00154   DC    F'22'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    A(Q00009)
         DC    F'6'
         DC    A(Q00010)
         DC    F'9'
         DC    F'0'
         DC    F'0'
         DC    F'20'
         DC    F'0'
P00155   DC    F'2'
P00156   DC    F'22'
         DC    A(Q00011)
P00158   DC    A(Q00012)
         DC    F'6'
P00160   DC    A(Q00013)
         DC    F'5'
P00162   DC    A(Q00014)
         DC    F'5'
P00163   DC    F'22'
         DC    A(Q00015)
         DC    F'0'
P00165   DC    A(T00059)
         DC    F'20'
P00168   DC    A(T00059)
         DC    F'20'
         DC    A(Q00017)
         DC    F'5'
P00171   DC    A(Q00016)
         DC    A(T00033)
         DC    A(T00049)
         DC    XL1'80',FL3'10'
P00172   DC    A(T00059)
         DC    F'20'
         DC    A(Q00019)
         DC    F'5'
P00174   DC    A(Q00018)
         DC    A(T00034)
         DC    A(T00049)
         DC    XL1'80',FL3'10'
P00175   DC    F'22'
         DC    F'0'
         DC    F'0'
P00178   DC    A(Q00020)
         DC    A(T00035)
         DC    A(T00049)
         DC    XL1'80',FL3'12'
P00179   DC    F'23'
P00180   DC    A(T00051)
         DC    F'4'
P00181   DC    A(T00046)
         DC    F'4'
P00183   DC    F'23'
         DC    F'0'
P00184   DC    A(T00057)
         DC    F'4'
P00186   DC    A(T00047)
         DC    F'4'
P00190   DC    A(Q00021)
         DC    A(T00036)
         DC    A(T00049)
         DC    XL1'80',FL3'8'
P00193   DC    A(Q00022)
         DC    A(T00037)
         DC    A(T00049)
         DC    XL1'80',FL3'13'
P00194   DC    A(T00038)
         DC    F'4'
P00195   DC    A(T00039)
         DC    F'4'
P00197   DC    F'23'
         DC    F'9'
P00199   DC    A(0)
         DC    F'4'
P00204   DC    A(Q00023)
         DC    A(T00040)
         DC    A(T00049)
         DC    XL1'80',FL3'12'
P00205   DC    A(T00041)
         DC    F'4'
P00206   DC    A(T00042)
         DC    F'4'
P00210   DC    A(Q00024)
         DC    A(T00043)
         DC    A(T00049)
         DC    XL1'80',FL3'13'
P00211   DC    F'6'
         DC    A(Q00025)
         DS    XL4
C00096   DC    V(F77OPEN)
C00098   DC    V(F77SETRC)
C00100   DC    V(F77WUBEG)
C00102   DC    V(F77WU)
C00105   DC    V(F77WUEND)
C00106   DC    F'1'
C00107   DC    F'10'
C00120   DC    V(F77RUBEG)
C00121   DC    F'0'
C00122   DC    V(F77RUEND)
C00123   DC    F'9'
C00125   DC    F'900'
C00128   DC    V(CHK)
C00129   DC    F'-3'
C00131   DC    F'-30'
C00135   DC    F'50'
C00139   DC    V(F77INQR)
C00141   DC    V(F77INQ)
C00142   DC    F'6'
C00145   DC    V(F77CLOSE)
C00148   DC    F'100'
C00151   DC    F'90'
C00157   DC    V(F77WRBEG)
C00159   DC    V(F77WRA)
C00161   DC    V(F77WREND)
C00164   DC    V(F77RDBEG)
C00166   DC    V(F77RDS)
C00167   DC    V(F77RDEND)
C00169   DC    V(F77STRCM)
C00176   DC    F'2'
C00182   DC    V(F77REWND)
C00185   DC    V(F77RU)
C00188   DC    F'4'
C00191   DC    V(F77BKSP)
C00196   DC    V(F77ENDF)
C00202   DC    F'20'
C00207   DC    F'3'
C00212   DC    V(F77WRI)
C00113   DC    H'-3'
C00115   DC    H'-30'
C00117   DC    H'-300'
C00198   DC    H'-4'
C00200   DC    H'-1'
Q00011   DC    C'(A/A)'
Q00015   DC    C'(A)'
Q00025   DC    C'('' >BAD'',I3)'
Q00001   DC    C'DIRECT'
Q00002   DC    C'DIRU PAST END'
Q00003   DC    C'DIRU REWRITE'
Q00004   DC    C'DIRU IN PLACE'
Q00005   DC    C'DIRU NEXTREC'
Q00006   DC    C'DIRECT'
Q00007   DC    C'DIRU REOPEN'
Q00008   DC    C'DIRU REOPEN END'
Q00009   DC    C'DIRECT'
Q00010   DC    C'FORMATTED'
Q00012   DC    C'SECOND'
Q00013   DC    C'THIRD'
Q00014   DC    C'FIRST'
Q00016   DC    C'DIRF SLASH'
Q00017   DC    C'THIRD'
Q00018   DC    C'DIRF FIRST'
Q00019   DC    C'FIRST'
Q00020   DC    C'DIRF NEXTREC'
Q00021   DC    C'SEQ READ'
Q00022   DC    C'SEQ BACKSPACE'
Q00023   DC    C'SEQ TRUNCATE'
Q00024   DC    C'SEQ AFTER EOF'
* CHK
CHK      CSECT
         USING *,15
         B     L00223
         DC    AL1(3),CL7'CHK'
L00223   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00224
L00225   DC    A(S00213)
L00224   L     15,L00225
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00213,13
         ST    1,S00213+72
L00216   DS    0H
         L     6,0(,1)
         L     5,4(,1)
         L     4,8(,1)
         L     3,12(,1)
         LA    3,0(,3)
         L     2,0(,5)
         LTR   2,2
         BC    7,L00217
L00218   DS    0H
         LA    1,P00226
         L     15,C00227
         BALR  14,15
         LR    0,6
         ST    0,P00228+0
         LR    0,3
         ST    0,P00228+4
         LA    1,P00228
         L     15,C00229
         BALR  14,15
         L     15,C00230
         BALR  14,15
         L     2,0(,4)
         A     2,C00231
         ST    2,0(,4)
L00219   DS    0H
L00220   DS    0H
L00221   DS    0H
         LA    0,0
         B     L00222
L00217   DS    0H
         LA    1,P00232
         L     15,C00227
         BALR  14,15
         LR    0,6
         ST    0,P00228+0
         LR    0,3
         ST    0,P00228+4
         LA    1,P00228
         L     15,C00229
         BALR  14,15
         L     15,C00230
         BALR  14,15
         B     L00219
L00222   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00213   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00226   DC    F'6'
         DC    A(Q00215)
P00228   DC    A(0)
         DC    A(0)
P00232   DC    F'6'
         DC    A(Q00214)
C00227   DC    V(F77WRBEG)
C00229   DC    V(F77WRA)
C00230   DC    V(F77WREND)
C00231   DC    F'1'
Q00214   DC    C'('' >'',A,'' OK'')'
Q00215   DC    C'('' >'',A,'' BAD'')'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
