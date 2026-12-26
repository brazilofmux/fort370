* main
F77MAIN  CSECT
         USING *,15
         B     L00124
         DC    AL1(7),CL7'F77MAIN'
L00124   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
L00125   DS    0H
         LA    11,2048(,12)
         LA    11,2048(,11)
         USING L00125+4096,11
         B     L00126
L00127   DC    A(S00000)
L00126   L     15,L00127
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00089   DS    0H
         LH    15,C00128
         ST    15,T00079               I
         LH    15,C00128
         ST    15,T00080               J
         LA    1,P00129
         L     15,C00130
         BALR  14,15
         LA    1,P00131
         L     15,C00132
         BALR  14,15
         LA    1,P00133
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         LA    1,P00137
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00140
         SR    2,2
L00140   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00143
         SR    5,5
L00143   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00146
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LE    0,C00151
         LCER  0,0
         STE   0,T00081                X
         LA    1,P00152
         L     15,C00130
         BALR  14,15
         LA    1,P00153
         L     15,C00132
         BALR  14,15
         LA    1,P00154
         L     15,C00134
         BALR  14,15
         LR    2,15
         C     2,C00142
         BC    8,L00091
L00090   DS    0H
         LA    1,P00155
         L     15,C00156
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    2,15
         C     2,C00142
         BC    8,L00091
L00092   DS    0H
         LA    1,P00157
         L     15,C00145
         BALR  14,15
         LA    1,P00158
         L     15,C00147
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00093   DS    0H
         LD    0,C00161
         LCDR  0,0
         STD   0,T00084                D
         LA    1,P00162
         L     15,C00130
         BALR  14,15
         LA    1,P00153
         L     15,C00132
         BALR  14,15
         LA    1,P00163
         L     15,C00134
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00164
         SR    2,2
L00164   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00165
         SR    5,5
L00165   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   5,5
         BC    7,L00095
L00094   DS    0H
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00168
         SR    2,2
L00168   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00169
         SR    5,5
L00169   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   5,5
         BC    7,L00095
L00096   DS    0H
         LA    1,P00170
         L     15,C00145
         BALR  14,15
         LA    1,P00171
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00095   DS    0H
         LA    1,P00172
         L     15,C00145
         BALR  14,15
         LA    1,P00173
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LD    0,T00084                D
         STD   0,S00000+344
         LD    0,S00000+344
         STD   0,P00174+0
         LA    1,P00174
         L     15,C00175
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    15,1
         ST    15,T00082               L
         LA    1,P00176
         L     15,C00130
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00178
         L     15,C00134
         BALR  14,15
         LA    1,P00179
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00180
         SR    2,2
L00180   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00181
         SR    5,5
L00181   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00182
         L     15,C00145
         BALR  14,15
         LA    1,P00183
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00082                L
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00184
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00185
         L     15,C00130
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00186
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00187
         SR    2,2
L00187   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00188
         SR    5,5
L00188   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00189
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LE    2,C00151
         LCER  2,2
         LE    0,C00151
         LCER  0,0
         STE   2,T00085                C
         STE   0,T00085+4              C
         LA    1,P00190
         L     15,C00130
         BALR  14,15
         LA    1,P00131
         L     15,C00132
         BALR  14,15
         LA    1,P00191
         L     15,C00134
         BALR  14,15
         LA    1,P00192
         L     15,C00193
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00194
         SR    2,2
L00194   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00195
         SR    5,5
L00195   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00196
         L     15,C00145
         BALR  14,15
         LA    1,P00197
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00085                C
         STE   0,S00000+344
         LE    0,T00085+4              C
         STE   0,S00000+352
         LE    0,S00000+344
         STE   0,P00174+0
         LE    0,S00000+352
         STE   0,P00174+4
         LA    1,P00174
         L     15,C00198
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00199
         L     15,C00130
         BALR  14,15
         LA    1,P00153
         L     15,C00132
         BALR  14,15
         LA    1,P00200
         L     15,C00134
         BALR  14,15
         LA    1,P00155
         L     15,C00156
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00201
         SR    2,2
L00201   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00202
         SR    5,5
L00202   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00172
         L     15,C00145
         BALR  14,15
         LA    1,P00203
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00204
         L     15,C00130
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00205
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00206
         SR    2,2
L00206   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00207
         SR    5,5
L00207   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00208
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LH    15,C00128
         ST    15,T00080               J
         LA    1,P00209
         L     15,C00130
         BALR  14,15
         LA    1,P00210
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         LA    1,P00137
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00211
         SR    2,2
L00211   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00212
         SR    5,5
L00212   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00213
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00214
         L     15,C00130
         BALR  14,15
         LA    1,P00210
         L     15,C00134
         BALR  14,15
         LA    1,P00137
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00215
         SR    2,2
L00215   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00216
         SR    5,5
L00216   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00217
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00218
         L     15,C00130
         BALR  14,15
         LA    1,P00210
         L     15,C00134
         BALR  14,15
         LA    1,P00155
         L     15,C00156
         BALR  14,15
         LA    1,P00166
         L     15,C00167
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00219
         SR    2,2
L00219   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00220
         SR    5,5
L00220   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00172
         L     15,C00145
         BALR  14,15
         LA    1,P00221
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         LD    0,T00084                D
         STD   0,S00000+344
         LD    0,S00000+344
         STD   0,P00174+0
         LA    1,P00174
         L     15,C00175
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LE    2,C00151
         LCER  2,2
         LE    0,C00151
         LCER  0,0
         STE   2,T00085                C
         STE   0,T00085+4              C
         LA    1,P00222
         L     15,C00130
         BALR  14,15
         LA    1,P00210
         L     15,C00134
         BALR  14,15
         LA    1,P00192
         L     15,C00193
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00223
         SR    2,2
L00223   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00224
         SR    5,5
L00224   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00196
         L     15,C00145
         BALR  14,15
         LA    1,P00225
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00085                C
         STE   0,S00000+344
         LE    0,T00085+4              C
         STE   0,S00000+352
         LE    0,S00000+344
         STE   0,P00174+0
         LE    0,S00000+352
         STE   0,P00174+4
         LA    1,P00174
         L     15,C00198
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00226
         L     15,C00130
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00227
         L     15,C00134
         BALR  14,15
         LA    1,P00155
         L     15,C00156
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00228
         SR    2,2
L00228   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00229
         SR    5,5
L00229   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00172
         L     15,C00145
         BALR  14,15
         LA    1,P00230
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00231
         L     15,C00130
         BALR  14,15
         LA    1,P00232
         L     15,C00132
         BALR  14,15
         LA    1,P00233
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         LA    1,P00137
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00234
         SR    2,2
L00234   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00235
         SR    5,5
L00235   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00236
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00232
         L     15,C00132
         BALR  14,15
         LA    1,P00239
         L     15,C00240
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00241
         SR    2,2
L00241   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00242
         SR    5,5
L00242   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00243
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00244
         L     15,C00245
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00246
         SR    2,2
L00246   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00247
         SR    5,5
L00247   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00248
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00249
         L     15,C00238
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00250
         L     15,C00145
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    2,15
         C     2,C00142
         BC    8,L00098
L00097   DS    0H
         LA    1,P00170
         L     15,C00145
         BALR  14,15
         LA    1,P00251
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00098   DS    0H
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00252
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00253
         L     15,C00145
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         LD    0,T00084                D
         STD   0,S00000+344
         LD    0,S00000+344
         STD   0,P00174+0
         LA    1,P00174
         L     15,C00175
         BALR  14,15
         L     3,T00082                L
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00184
         BALR  14,15
         LE    0,T00085                C
         STE   0,S00000+344
         LE    0,T00085+4              C
         STE   0,S00000+352
         LE    0,S00000+344
         STE   0,P00174+0
         LE    0,S00000+352
         STE   0,P00174+4
         LA    1,P00174
         L     15,C00198
         BALR  14,15
         LA    1,P00254
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00255
         SR    2,2
L00255   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00256
         SR    5,5
L00256   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00257
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00258
         L     15,C00259
         BALR  14,15
         L     2,T00079                I
         ST    2,T00074
         LA    1,P00260
         L     15,C00261
         BALR  14,15
         L     15,C00262
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00263
         SR    2,2
L00263   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00264
         SR    5,5
L00264   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00265
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00266
         L     15,C00267
         BALR  14,15
         LA    1,P00268
         L     15,C00269
         BALR  14,15
         L     15,C00270
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00271
         SR    2,2
L00271   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00272
         SR    5,5
L00272   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00273
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00274
         L     15,C00130
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00275
         L     15,C00240
         BALR  14,15
         LA    1,P00276
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00277
         SR    2,2
L00277   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00278
         SR    5,5
L00278   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00279
         L     15,C00145
         BALR  14,15
         LA    1,P00280
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LA    1,P00281
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00131
         L     15,C00132
         BALR  14,15
         LA    1,P00282
         L     15,C00240
         BALR  14,15
         LA    1,P00153
         L     15,C00149
         BALR  14,15
         LA    1,P00131
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00283
         SR    2,2
L00283   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00284
         SR    5,5
L00284   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00279
         L     15,C00145
         BALR  14,15
         LA    1,P00285
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LA    1,P00281
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00177
         L     15,C00132
         BALR  14,15
         LA    1,P00286
         L     15,C00240
         BALR  14,15
         LA    1,P00232
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00287
         SR    2,2
L00287   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00288
         SR    5,5
L00288   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00279
         L     15,C00145
         BALR  14,15
         LA    1,P00289
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         LA    1,P00281
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    15,5
         ST    15,T00079               I
         LA    1,P00237
         L     15,C00238
         BALR  14,15
         LA    1,P00290
         L     15,C00259
         BALR  14,15
         L     2,T00079                I
         ST    2,T00075
         LA    1,P00291
         L     15,C00261
         BALR  14,15
         L     15,C00262
         BALR  14,15
         LR    2,15
         C     2,C00139
         LA    3,1
         BC    8,L00292
         SR    3,3
L00292   DS    0H
         LCR   4,3
         LR    3,2
         X     3,C00141
         NR    3,4
         XR    3,2
         C     2,C00142
         LA    5,1
         BC    8,L00293
         SR    5,5
L00293   DS    0H
         LCR   4,5
         LA    2,1
         XR    2,3
         NR    2,4
         XR    3,2
         LA    1,P00290
         L     15,C00259
         BALR  14,15
         L     2,T00079                I
         ST    2,T00076
         LA    1,P00294
         L     15,C00261
         BALR  14,15
         L     2,T00079                I
         A     2,C00139
         ST    2,T00077
         LA    1,P00295
         L     15,C00261
         BALR  14,15
         L     2,T00079                I
         A     2,C00142
         ST    2,T00078
         LA    1,P00296
         L     15,C00261
         BALR  14,15
         L     15,C00262
         BALR  14,15
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00297
         L     15,C00147
         BALR  14,15
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00290
         L     15,C00298
         BALR  14,15
         LA    15,0
         ST    15,T00079               I
         LA    1,P00299
         L     15,C00300
         BALR  14,15
         LA    1,P00301
         L     15,C00302
         BALR  14,15
         LA    1,P00303
         L     15,C00302
         BALR  14,15
         L     15,C00304
         BALR  14,15
         LR    3,15
         C     3,C00139
         LA    2,1
         BC    8,L00305
         SR    2,2
L00305   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00141
         NR    2,4
         XR    2,3
         C     3,C00142
         LA    5,1
         BC    8,L00306
         SR    5,5
L00306   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00307
         L     15,C00147
         BALR  14,15
         LR    0,2
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     3,T00080                J
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00308
         L     15,C00300
         BALR  14,15
         LR    2,15
         C     2,C00142
         BC    8,L00100
L00099   DS    0H
         LA    2,4
         LA    3,3
L00101   DS    0H
         C     3,C00309
         BC    2,L00102
L00103   DS    0H
         L     15,C00304
         BALR  14,15
         LR    2,15
         C     2,C00142
         BC    8,L00100
L00104   DS    0H
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00310
         L     15,C00147
         BALR  14,15
         LA    1,P00311
         L     15,C00149
         BALR  14,15
         L     3,T00088+8              IA
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00105   DS    0H
         LA    1,P00312
         L     15,C00130
         BALR  14,15
         LA    1,P00131
         L     15,C00132
         BALR  14,15
         LA    1,P00313
         L     15,C00134
         BALR  14,15
         LR    2,15
         C     2,C00139
         BC    8,L00107
L00106   DS    0H
         C     2,C00142
         BC    8,L00109
L00108   DS    0H
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         LA    1,P00137
         L     15,C00136
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    2,15
         C     2,C00139
         BC    8,L00107
L00110   DS    0H
         C     2,C00142
         BC    8,L00109
L00111   DS    0H
L00109   DS    0H
         LA    1,P00170
         L     15,C00145
         BALR  14,15
         LA    1,P00314
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00107   DS    0H
         LA    1,P00315
         L     15,C00132
         BALR  14,15
         LA    1,P00316
         L     15,C00134
         BALR  14,15
         LR    2,15
         C     2,C00139
         BC    8,L00109
L00112   DS    0H
         C     2,C00142
         BC    8,L00114
L00113   DS    0H
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         LA    1,P00155
         L     15,C00156
         BALR  14,15
         L     15,C00138
         BALR  14,15
         LR    2,15
         C     2,C00139
         BC    8,L00109
L00115   DS    0H
         C     2,C00142
         BC    8,L00114
L00116   DS    0H
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00317
         L     15,C00147
         BALR  14,15
         LA    1,P00311
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
L00114   DS    0H
         LA    1,P00290
         L     15,C00298
         BALR  14,15
         LA    1,P00318
         L     15,C00300
         BALR  14,15
         LA    1,P00301
         L     15,C00302
         BALR  14,15
         L     15,C00304
         BALR  14,15
         LA    1,P00144
         L     15,C00145
         BALR  14,15
         LA    1,P00319
         L     15,C00147
         BALR  14,15
         LA    1,P00311
         L     15,C00149
         BALR  14,15
         L     3,T00079                I
         LR    0,3
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00149
         BALR  14,15
         L     15,C00150
         BALR  14,15
         LA    1,P00311
         L     15,C00320
         BALR  14,15
         B     L00123
L00091   DS    0H
         LA    1,P00157
         L     15,C00145
         BALR  14,15
         LA    1,P00321
         L     15,C00147
         BALR  14,15
         LE    0,T00081                X
         STE   0,S00000+344
         LE    0,S00000+344
         STE   0,P00159+0
         LA    1,P00159
         L     15,C00160
         BALR  14,15
         L     15,C00150
         BALR  14,15
         B     L00093
L00100   DS    0H
         LA    1,P00170
         L     15,C00145
         BALR  14,15
         LA    1,P00322
         L     15,C00147
         BALR  14,15
         L     15,C00150
         BALR  14,15
         B     L00105
L00102   DS    0H
         LR    4,2
         AH    4,C00323
         LA    5,T00088
         AR    5,4
         LR    0,5
         ST    0,P00324+0
         LA    1,P00324
         L     15,C00302
         BALR  14,15
         AH    3,C00325
         A     2,C00326
         B     L00101
L00117   DS    0H
L00118   DS    0H
L00119   DS    0H
L00120   DS    0H
L00121   DS    0H
L00122   DS    0H
L00123   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
         DROP  11
S00000   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
T00074   DS    XL4
         DS    XL4
T00075   DS    XL4
         DS    XL4
T00076   DS    XL4
         DS    XL4
T00077   DS    XL4
         DS    XL4
T00078   DS    XL4
         DS    XL4
T00079   DS    XL8
T00080   DS    XL8
T00081   DS    XL8
T00082   DS    XL8
T00083   DS    XL8
T00084   DS    XL12
         DS    XL4
T00085   DS    XL12
         DS    XL4
T00086   DS    XL12
         DS    XL4
T00087   DS    XL12
         DS    XL4
T00088   DS    XL24
         DS    2D
P00129   DC    A(T00086)
         DC    F'8'
         DC    A(Q00001)
         DC    F'8'
P00131   DC    F'7'
P00133   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00002)
         DC    F'11'
P00135   DC    A(T00079)
P00137   DC    A(T00080)
P00144   DC    F'6'
         DC    A(Q00003)
P00146   DC    A(Q00004)
         DC    F'4'
P00148   DC    A(0)
P00152   DC    A(T00086)
         DC    F'8'
         DC    A(Q00005)
         DC    F'5'
P00153   DC    F'6'
P00154   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00006)
         DC    F'10'
P00155   DC    A(T00081)
P00157   DC    F'6'
         DC    A(Q00007)
P00158   DC    A(Q00008)
         DC    F'8'
P00159   DC    A(0)
P00162   DC    A(T00086)
         DC    F'8'
         DC    A(Q00010)
         DC    F'6'
P00163   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00011)
         DC    F'11'
P00166   DC    A(T00084)
P00170   DC    F'6'
         DC    F'0'
P00171   DC    A(Q00012)
         DC    F'9'
P00172   DC    F'6'
         DC    A(Q00013)
P00173   DC    A(Q00014)
         DC    F'4'
         DS    F
P00174   DC    A(0)
         DC    A(0)
P00176   DC    A(T00086)
         DC    F'8'
         DC    A(Q00015)
         DC    F'2'
P00177   DC    F'4'
P00178   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00016)
         DC    F'11'
P00179   DC    A(T00082)
P00182   DC    F'6'
         DC    A(Q00017)
P00183   DC    A(Q00018)
         DC    F'4'
P00185   DC    A(T00086)
         DC    F'8'
         DC    A(Q00019)
         DC    F'4'
P00186   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00020)
         DC    F'11'
P00189   DC    A(Q00021)
         DC    F'4'
P00190   DC    A(T00086)
         DC    F'8'
         DC    A(Q00022)
         DC    F'8'
P00191   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00023)
         DC    F'11'
P00192   DC    A(T00085)
P00196   DC    F'6'
         DC    A(Q00024)
P00197   DC    A(Q00025)
         DC    F'4'
P00199   DC    A(T00086)
         DC    F'8'
         DC    A(Q00026)
         DC    F'8'
P00200   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00027)
         DC    F'11'
P00203   DC    A(Q00028)
         DC    F'4'
P00204   DC    A(T00086)
         DC    F'8'
         DC    A(Q00029)
         DC    F'4'
P00205   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00030)
         DC    F'11'
P00208   DC    A(Q00031)
         DC    F'4'
P00209   DC    A(T00086)
         DC    F'8'
         DC    A(Q00032)
         DC    F'6'
P00210   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    F'0'
         DC    F'11'
P00213   DC    A(Q00033)
         DC    F'4'
P00214   DC    A(T00086)
         DC    F'8'
         DC    A(Q00034)
         DC    F'3'
P00217   DC    A(Q00035)
         DC    F'4'
P00218   DC    A(T00086)
         DC    F'8'
         DC    A(Q00036)
         DC    F'8'
P00221   DC    A(Q00037)
         DC    F'4'
P00222   DC    A(T00086)
         DC    F'8'
         DC    A(Q00038)
         DC    F'7'
P00225   DC    A(Q00039)
         DC    F'4'
P00226   DC    A(T00086)
         DC    F'8'
         DC    A(Q00040)
         DC    F'1'
P00227   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00041)
         DC    F'11'
P00230   DC    A(Q00042)
         DC    F'4'
P00231   DC    A(T00087)
         DC    F'8'
         DC    A(Q00043)
         DC    F'7'
P00232   DC    F'8'
P00233   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(T00087)
         DC    F'11'
P00236   DC    A(Q00044)
         DC    F'4'
P00237   DC    F'11'
P00239   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(T00087)
P00243   DC    A(Q00045)
         DC    F'4'
P00244   DC    F'44'
         DC    A(Q00046)
         DC    F'11'
P00248   DC    A(Q00047)
         DC    F'4'
P00249   DC    F'10'
P00250   DC    F'45'
         DC    A(Q00048)
P00251   DC    A(Q00049)
         DC    F'9'
P00252   DC    A(Q00050)
         DC    F'4'
P00253   DC    F'45'
         DC    F'0'
P00254   DC    A(T00086)
         DC    F'8'
P00257   DC    A(Q00051)
         DC    F'4'
P00258   DC    F'45'
P00260   DC    A(T00074)
         DC    F'4'
P00265   DC    A(Q00052)
         DC    F'4'
P00266   DC    F'45'
         DC    A(Q00053)
         DC    F'3'
         DC    F'0'
         DC    F'11'
P00268   DC    A(Q00054)
         DC    F'1'
         DC    F'1'
         DC    A(T00079)
         DC    F'4'
         DC    F'1'
P00273   DC    A(Q00055)
         DC    F'4'
P00274   DC    A(T00083)
         DC    F'4'
         DC    A(Q00056)
         DC    F'4'
P00275   DC    A(T00083)
         DC    F'4'
         DC    F'1'
         DC    A(Q00057)
P00276   DC    F'5'
P00279   DC    F'6'
         DC    A(Q00058)
P00280   DC    A(Q00059)
         DC    F'4'
P00281   DC    A(T00083)
         DC    F'4'
P00282   DC    A(T00083)
         DC    F'4'
         DC    F'1'
         DC    A(Q00060)
P00285   DC    A(Q00061)
         DC    F'4'
P00286   DC    A(T00083)
         DC    F'4'
         DC    F'1'
         DC    A(Q00062)
P00289   DC    A(Q00063)
         DC    F'4'
P00290   DC    F'1'
P00291   DC    A(T00075)
         DC    F'4'
P00294   DC    A(T00076)
         DC    F'4'
P00295   DC    A(T00077)
         DC    F'4'
P00296   DC    A(T00078)
         DC    F'4'
P00297   DC    A(Q00064)
         DC    F'4'
P00299   DC    F'1'
         DC    F'11'
P00301   DC    A(T00079)
         DC    F'4'
P00303   DC    A(T00080)
         DC    F'4'
P00307   DC    A(Q00065)
         DC    F'4'
P00308   DC    F'1'
         DC    F'10'
P00310   DC    A(Q00066)
         DC    F'4'
P00311   DC    F'0'
P00312   DC    A(T00086)
         DC    F'8'
         DC    A(Q00068)
         DC    F'5'
P00313   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00069)
         DC    F'11'
P00314   DC    A(Q00070)
         DC    F'9'
P00315   DC    F'9'
P00316   DC    A(T00086)
         DC    F'8'
         DC    F'1'
         DC    A(Q00071)
         DC    F'11'
P00317   DC    A(Q00072)
         DC    F'4'
P00318   DC    F'1'
         DC    F'0'
P00319   DC    A(Q00073)
         DC    F'4'
P00321   DC    A(Q00009)
         DC    F'8'
P00322   DC    A(Q00067)
         DC    F'9'
P00324   DC    A(0)
         DC    F'4'
         DS    XL4
C00161   DC    X'4190000000000000'
C00130   DC    V(F77STRCP)
C00132   DC    V(F77FMTLM)
C00134   DC    V(F77RDBI)
C00136   DC    V(F77RDI)
C00138   DC    V(F77RDEND)
C00139   DC    F'1'
C00141   DC    F'-1'
C00142   DC    F'2'
C00145   DC    V(F77WRBEG)
C00147   DC    V(F77WRA)
C00149   DC    V(F77WRI)
C00150   DC    V(F77WREND)
C00151   DC    X'41900000'
C00156   DC    V(F77RDR)
C00160   DC    V(F77WRR)
C00167   DC    V(F77RDD)
C00175   DC    V(F77WRD)
C00184   DC    V(F77WRL)
C00193   DC    V(F77RDC)
C00198   DC    V(F77WRC)
C00238   DC    V(F77IOCTL)
C00240   DC    V(F77WRBI)
C00245   DC    V(F77RDBEG)
C00259   DC    V(F77WUBEG)
C00261   DC    V(F77WU)
C00262   DC    V(F77WUEND)
C00267   DC    V(F77NMLBG)
C00269   DC    V(F77NMLIT)
C00270   DC    V(F77NMLEN)
C00298   DC    V(F77REWND)
C00300   DC    V(F77RUBEG)
C00302   DC    V(F77RU)
C00304   DC    V(F77RUEND)
C00309   DC    F'0'
C00320   DC    V(EXIT)
C00326   DC    F'4'
C00128   DC    H'-9'
C00323   DC    H'-4'
C00325   DC    H'-1'
Q00003   DC    C'('' >'',A,4I6)'
Q00007   DC    C'('' >'',A,F9.3)'
Q00013   DC    C'('' >'',A,I6,2F9.3)'
Q00017   DC    C'('' >'',A,I6,L4)'
Q00024   DC    C'('' >'',A,I6,2F9.3)'
Q00058   DC    C'('' >'',A,I6,1X,A)'
Q00001   DC    C'   12X45'
Q00002   DC    C'(I3,I5)'
Q00004   DC    C'INT '
Q00005   DC    C'1.2.3'
Q00006   DC    C'(F8.0)'
Q00008   DC    C'REAL GO '
Q00009   DC    C'REAL ERR'
Q00010   DC    C'1.5D0W'
Q00011   DC    C'(D8.0)'
Q00012   DC    C'WRONG WAY'
Q00014   DC    C'DBLE'
Q00015   DC    C'XY'
Q00016   DC    C'(L4)'
Q00018   DC    C'LOG '
Q00019   DC    C'12G4'
Q00020   DC    C'(Z4)'
Q00021   DC    C'HEX '
Q00022   DC    C'1.0 2.0Z'
Q00023   DC    C'(2F4.0)'
Q00025   DC    C'CPLX'
Q00026   DC    C' 1.5E+1 '
Q00027   DC    C'(F8.0)'
Q00028   DC    C'GOOD'
Q00029   DC    C'-  7'
Q00030   DC    C'(I4)'
Q00031   DC    C'GOOD'
Q00032   DC    C'12 ABC'
Q00033   DC    C'LIST'
Q00034   DC    C'1.5'
Q00035   DC    C'LINT'
Q00036   DC    C'1.5E2 2.'
Q00037   DC    C'LREA'
Q00038   DC    C'(1.0,Q)'
Q00039   DC    C'LCPX'
Q00040   DC    C'T'
Q00041   DC    C'(L4)'
Q00042   DC    C'TYPE'
Q00043   DC    C'(I5,Q3)'
Q00044   DC    C'RFMT'
Q00045   DC    C'WFMT'
Q00046   DC    C'(I5)'
Q00047   DC    C'RNDD'
Q00048   DC    C'(I5)'
Q00049   DC    C'WRONG WAY'
Q00050   DC    C'WNDD'
Q00051   DC    C'LNDD'
Q00052   DC    C'UNDD'
Q00053   DC    C'GRP'
Q00054   DC    C'I'
Q00055   DC    C'NNDD'
Q00056   DC    C'KEEP'
Q00057   DC    C'(I8)'
Q00059   DC    C'WINT'
Q00060   DC    C'(I4/I4)'
Q00061   DC    C'WREC'
Q00062   DC    C'(I4)'
Q00063   DC    C'WOK '
Q00064   DC    C'WUNF'
Q00065   DC    C'RUNF'
Q00066   DC    C'NEXT'
Q00067   DC    C'WRONG WAY'
Q00068   DC    C'    3'
Q00069   DC    C'(I5/I5)'
Q00070   DC    C'WRONG WAY'
Q00071   DC    C'(I5,F3.0)'
Q00072   DC    C'BOTH'
Q00073   DC    C'LAST'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
