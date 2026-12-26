* main
F77MAIN  CSECT
         USING *,15
         B     L00049
         DC    AL1(7),CL7'F77MAIN'
L00049   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00050
L00051   DC    A(S00000)
L00050   L     15,L00051
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00033   DS    0H
         L     6,C00053
         LA    1,P00054
         L     15,C00055
         BALR  14,15
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         LA    1,P00058
         L     15,C00059
         BALR  14,15
         LA    1,P00060
         L     15,C00061
         BALR  14,15
         LA    15,1
         ST    15,T00026
         LA    1,P00062
         L     15,C00063
         BALR  14,15
         LA    15,2
         ST    15,T00027
         LA    1,P00064
         L     15,C00063
         BALR  14,15
         LA    15,3
         ST    15,T00028
         LA    1,P00065
         L     15,C00063
         BALR  14,15
         L     15,C00066
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00068
         SR    2,2
L00068   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00071
         SR    5,5
L00071   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00074
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00058
         L     15,C00059
         BALR  14,15
         LA    1,P00060
         L     15,C00061
         BALR  14,15
         LR    5,6
         AH    5,C00080
         LA    2,4
         LA    3,6
L00034   DS    0H
         C     3,C00081
         BC    2,L00035
L00036   DS    0H
         L     15,C00066
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00082
         SR    2,2
L00082   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00083
         SR    5,5
L00083   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00084
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00060
         L     15,C00061
         BALR  14,15
         LA    15,4
         ST    15,T00031
         LA    1,P00085
         L     15,C00063
         BALR  14,15
         LA    15,5
         ST    15,T00029
         LA    1,P00086
         L     15,C00063
         BALR  14,15
         LA    15,6
         ST    15,T00030
         LA    1,P00087
         L     15,C00063
         BALR  14,15
         L     15,C00066
         BALR  14,15
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         LA    1,P00088
         L     15,C00089
         BALR  14,15
         LR    5,6
         AH    5,C00080
         LA    2,4
         LA    3,6
L00037   DS    0H
         C     3,C00081
         BC    2,L00038
L00039   DS    0H
         L     15,C00090
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00091
         SR    2,2
L00091   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00092
         SR    5,5
L00092   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00093
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LR    4,6
         AH    4,C00080
         LA    2,4
         LA    3,6
L00040   DS    0H
         C     3,C00081
         BC    2,L00041
L00042   DS    0H
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00088
         L     15,C00089
         BALR  14,15
         LA    1,P00094
         L     15,C00095
         BALR  14,15
         LA    1,P00096
         L     15,C00095
         BALR  14,15
         LA    1,P00097
         L     15,C00095
         BALR  14,15
         L     15,C00090
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00098
         SR    2,2
L00098   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00099
         SR    5,5
L00099   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00100
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     14,C00053
         L     3,0(,14)                K
         LR    0,3
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     14,C00101
         L     3,0(,14)                K
         LR    0,3
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     14,C00102
         L     3,0(,14)                K
         LR    0,3
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00103
         L     15,C00057
         BALR  14,15
         LA    1,P00104
         L     15,C00089
         BALR  14,15
         LR    2,15
         C     2,C00070
         BC    8,L00044
L00043   DS    0H
         LA    1,P00094
         L     15,C00095
         BALR  14,15
         L     15,C00090
         BALR  14,15
         LR    2,15
         C     2,C00070
         BC    8,L00044
L00045   DS    0H
         LA    1,P00105
         L     15,C00073
         BALR  14,15
         LA    1,P00106
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
L00044   DS    0H
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00107
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00088
         L     15,C00089
         BALR  14,15
         LA    1,P00094
         L     15,C00095
         BALR  14,15
         L     15,C00090
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00108
         SR    2,2
L00108   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00109
         SR    5,5
L00109   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00110
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00111
         L     15,C00112
         BALR  14,15
         LA    1,P00113
         L     15,C00055
         BALR  14,15
         LA    1,P00056
         L     15,C00057
         BALR  14,15
         LA    1,P00058
         L     15,C00059
         BALR  14,15
         LA    1,P00114
         L     15,C00115
         BALR  14,15
         LA    1,P00116
         L     15,C00073
         BALR  14,15
         LA    1,P00117
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00118
         SR    2,2
L00118   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00119
         SR    5,5
L00119   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00120
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00058
         L     15,C00059
         BALR  14,15
         LA    1,P00121
         L     15,C00115
         BALR  14,15
         LA    1,P00122
         L     15,C00073
         BALR  14,15
         LA    1,P00123
         L     15,C00075
         BALR  14,15
         LA    1,P00124
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00125
         SR    2,2
L00125   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00126
         SR    5,5
L00126   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00072
         L     15,C00073
         BALR  14,15
         LA    1,P00127
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00114
         L     15,C00115
         BALR  14,15
         LA    1,P00128
         L     15,C00073
         BALR  14,15
         LA    1,P00129
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00130
         L     15,C00131
         BALR  14,15
         LA    1,P00132
         L     15,C00057
         BALR  14,15
         LA    1,P00114
         L     15,C00115
         BALR  14,15
         LA    1,P00133
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         L     15,C00137
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00138
         SR    2,2
L00138   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00139
         SR    5,5
L00139   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00140
         L     15,C00073
         BALR  14,15
         LA    1,P00141
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LA    1,P00135
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00079
         L     15,C00057
         BALR  14,15
         LA    1,P00114
         L     15,C00115
         BALR  14,15
         LA    1,P00142
         L     15,C00134
         BALR  14,15
         LA    1,P00135
         L     15,C00136
         BALR  14,15
         L     15,C00137
         BALR  14,15
         LR    3,15
         C     3,C00067
         LA    2,1
         BC    8,L00143
         SR    2,2
L00143   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00069
         NR    2,4
         XR    2,3
         C     3,C00070
         LA    5,1
         BC    8,L00144
         SR    5,5
L00144   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LA    1,P00140
         L     15,C00073
         BALR  14,15
         LA    1,P00145
         L     15,C00075
         BALR  14,15
         LR    0,2
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         LA    1,P00135
         L     15,C00075
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    1,P00146
         L     15,C00147
         BALR  14,15
         B     L00048
L00035   DS    0H
         LR    4,5
         AR    4,2
         LR    0,4
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00063
         BALR  14,15
         AH    3,C00149
         A     2,C00150
         B     L00034
L00038   DS    0H
         LR    4,5
         AR    4,2
         LR    0,4
         ST    0,P00148+0
         LA    1,P00148
         L     15,C00095
         BALR  14,15
         AH    3,C00149
         A     2,C00150
         B     L00037
L00041   DS    0H
         L     7,0(2,4)
         LR    0,7
         ST    0,P00076+0
         LA    1,P00076
         L     15,C00077
         BALR  14,15
         AH    3,C00149
         A     2,C00150
         B     L00040
L00046   DS    0H
L00047   DS    0H
L00048   DS    0H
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
T00031   DS    XL12
         DS    XL4
T00032   DS    XL68
         DS    XL4
P00054   DC    F'21'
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
P00056   DC    F'1'
P00058   DC    F'11'
P00060   DC    F'21'
P00062   DC    A(T00026)
         DC    F'4'
P00064   DC    A(T00027)
         DC    F'4'
P00065   DC    A(T00028)
         DC    F'4'
P00072   DC    F'6'
         DC    A(Q00002)
P00074   DC    A(Q00003)
         DC    F'4'
P00076   DC    A(0)
P00079   DC    F'2'
P00084   DC    A(Q00004)
         DC    F'4'
P00085   DC    A(T00031)
         DC    F'4'
P00086   DC    A(T00029)
         DC    F'4'
P00087   DC    A(T00030)
         DC    F'4'
P00088   DC    F'21'
         DC    F'11'
P00093   DC    A(Q00005)
         DC    F'4'
P00094   DC    A(G00052)
         DC    F'4'
P00096   DC    A(G00052+4)
         DC    F'4'
P00097   DC    A(G00052+8)
         DC    F'4'
P00100   DC    A(Q00006)
         DC    F'4'
P00103   DC    F'99'
P00104   DC    F'21'
         DC    F'10'
P00105   DC    F'6'
         DC    F'0'
P00106   DC    A(Q00007)
         DC    F'9'
P00107   DC    A(Q00008)
         DC    F'4'
P00110   DC    A(Q00009)
         DC    F'4'
P00111   DC    F'21'
         DC    F'0'
         DC    F'0'
P00113   DC    F'22'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    F'0'
         DC    A(Q00010)
         DC    F'6'
         DC    A(Q00011)
         DC    F'9'
         DC    F'0'
         DC    F'0'
         DC    F'20'
         DC    F'0'
P00114   DC    F'3'
P00116   DC    F'22'
         DC    A(Q00012)
P00117   DC    A(Q00013)
         DC    F'3'
P00120   DC    A(Q00014)
         DC    F'4'
P00121   DC    F'7'
P00122   DC    F'22'
         DC    A(Q00015)
P00123   DC    A(Q00016)
         DC    F'3'
P00124   DC    F'5'
P00127   DC    A(Q00017)
         DC    F'4'
P00128   DC    F'22'
         DC    A(Q00018)
P00129   DC    A(Q00019)
         DC    F'3'
P00130   DC    A(T00032)
         DC    F'20'
         DC    A(Q00020)
         DC    F'4'
P00132   DC    F'77'
P00133   DC    F'22'
         DC    A(Q00021)
         DC    F'11'
P00135   DC    A(T00032)
         DC    F'20'
P00140   DC    F'6'
         DC    A(Q00022)
P00141   DC    A(Q00023)
         DC    F'4'
P00142   DC    F'22'
         DC    A(Q00024)
         DC    F'11'
P00145   DC    A(Q00025)
         DC    F'4'
P00146   DC    F'0'
P00148   DC    A(0)
         DC    F'4'
C00053   DC    A(G00052)
C00055   DC    V(F77OPEN)
C00057   DC    V(F77SETRC)
C00059   DC    V(F77IOCTL)
C00061   DC    V(F77WUBEG)
C00063   DC    V(F77WU)
C00066   DC    V(F77WUEND)
C00067   DC    F'1'
C00069   DC    F'-1'
C00070   DC    F'2'
C00073   DC    V(F77WRBEG)
C00075   DC    V(F77WRA)
C00077   DC    V(F77WRI)
C00078   DC    V(F77WREND)
C00081   DC    F'0'
C00089   DC    V(F77RUBEG)
C00090   DC    V(F77RUEND)
C00095   DC    V(F77RU)
C00101   DC    A(G00052+4)
C00102   DC    A(G00052+8)
C00112   DC    V(F77CLOSE)
C00115   DC    V(F77FMTLM)
C00131   DC    V(F77STRCP)
C00134   DC    V(F77RDBEG)
C00136   DC    V(F77RDS)
C00137   DC    V(F77RDEND)
C00147   DC    V(EXIT)
C00150   DC    F'4'
C00080   DC    H'-4'
C00149   DC    H'-1'
Q00002   DC    C'('' >'',A,7I4)'
Q00022   DC    C'('' >'',A,I4,1X,A)'
Q00001   DC    C'DIRECT'
Q00003   DC    C'W1  '
Q00004   DC    C'WLNG'
Q00005   DC    C'RLNG'
Q00006   DC    C'R2  '
Q00007   DC    C'WRONG WAY'
Q00008   DC    C'RNO '
Q00009   DC    C'NREC'
Q00010   DC    C'DIRECT'
Q00011   DC    C'FORMATTED'
Q00012   DC    C'(A)'
Q00013   DC    C'ABC'
Q00014   DC    C'F1  '
Q00015   DC    C'(A,I30)'
Q00016   DC    C'ABC'
Q00017   DC    C'FLNG'
Q00018   DC    C'(A)'
Q00019   DC    C'DEF'
Q00020   DC    C'KEPT'
Q00021   DC    C'(A)'
Q00023   DC    C'FNO '
Q00024   DC    C'(A)'
Q00025   DC    C'F2  '
G00052   CSECT
         DS    0D
         DC    X'000000010000000200000003000000040000000500000006'
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
