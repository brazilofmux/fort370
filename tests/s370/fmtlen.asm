* main
F77MAIN  CSECT
         USING *,15
         B     L00024
         DC    AL1(7),CL7'F77MAIN'
L00024   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00025
L00026   DC    A(S00000)
L00025   L     15,L00026
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00000,13
         ST    1,S00000+72
L00017   DS    0H
         LA    1,P00027
         L     15,C00028
         BALR  14,15
         LA    1,P00029
         L     15,C00028
         BALR  14,15
         LA    1,P00030
         L     15,C00028
         BALR  14,15
         LA    15,0
         ST    15,T00011               K
         LA    1,P00031
         L     15,C00032
         BALR  14,15
         LA    1,P00033
         L     15,C00034
         BALR  14,15
         LR    3,15
         C     3,C00035
         LA    2,1
         BC    8,L00036
         SR    2,2
L00036   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00037
         NR    2,4
         XR    2,3
         C     3,C00038
         LA    5,1
         BC    8,L00039
         SR    5,5
L00039   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   5,5
         BC    7,L00019
L00018   DS    0H
         LA    1,P00040
         L     15,C00041
         BALR  14,15
         L     15,C00042
         BALR  14,15
         LR    3,15
         C     3,C00035
         LA    2,1
         BC    8,L00043
         SR    2,2
L00043   DS    0H
         LCR   4,2
         LR    2,3
         X     2,C00037
         NR    2,4
         XR    2,3
         C     3,C00038
         LA    5,1
         BC    8,L00044
         SR    5,5
L00044   DS    0H
         LCR   4,5
         LA    3,1
         XR    3,2
         NR    3,4
         XR    2,3
         LTR   5,5
         BC    7,L00019
L00020   DS    0H
         LA    1,P00045
         L     15,C00046
         BALR  14,15
         B     L00023
L00019   DS    0H
         LA    1,P00047
         L     15,C00048
         BALR  14,15
         LR    0,2
         ST    0,P00049+0
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     3,T00011                K
         LR    0,3
         ST    0,P00049+0
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     15,C00051
         BALR  14,15
         LA    1,P00052
         L     15,C00028
         BALR  14,15
         LA    1,P00053
         L     15,C00028
         BALR  14,15
         LA    1,P00054
         L     15,C00032
         BALR  14,15
         LA    1,P00055
         L     15,C00034
         BALR  14,15
         LA    1,P00040
         L     15,C00041
         BALR  14,15
         L     15,C00042
         BALR  14,15
         LA    1,P00056
         L     15,C00048
         BALR  14,15
         L     3,T00011                K
         LR    0,3
         ST    0,P00049+0
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     15,C00051
         BALR  14,15
         LA    1,P00057
         L     15,C00028
         BALR  14,15
         LA    1,P00058
         L     15,C00032
         BALR  14,15
         LA    1,P00059
         L     15,C00048
         BALR  14,15
         L     3,T00011                K
         LR    0,3
         ST    0,P00049+0
         LA    1,P00049
         L     15,C00050
         BALR  14,15
         L     15,C00051
         BALR  14,15
         LA    1,P00060
         L     15,C00028
         BALR  14,15
         LA    1,P00061
         L     15,C00028
         BALR  14,15
         LA    15,2
         ST    15,T00013
         LA    1,P00062
         L     15,C00063
         BALR  14,15
         LA    1,P00064
         L     15,C00065
         BALR  14,15
         LA    1,P00064
         L     15,C00066
         BALR  14,15
L00021   DS    0H
L00022   DS    0H
L00023   DS    0H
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
T00011   DS    XL8
T00012   DS    XL12
         DS    XL4
T00013   DS    XL12
         DS    XL4
T00014   DS    XL16
T00015   DS    XL20
         DS    XL4
T00016   DS    XL28
         DS    XL4
P00027   DC    A(FMTS)
         DC    F'4'
         DC    A(Q00001)
         DC    F'4'
P00029   DC    A(FMTS+4)
         DC    F'2'
         DC    A(Q00002)
         DC    F'2'
P00030   DC    A(T00012)
         DC    F'8'
         DC    A(Q00003)
         DC    F'8'
P00031   DC    F'4'
P00033   DC    A(T00012)
         DC    F'8'
         DC    F'1'
         DC    A(FMTS)
         DC    F'11'
P00040   DC    A(T00011)
P00045   DC    F'1'
P00047   DC    F'6'
         DC    A(Q00004)
P00049   DC    A(0)
P00052   DC    A(T00016)
         DC    F'3'
         DC    A(Q00005)
         DC    F'3'
P00053   DC    A(T00016+3)
         DC    F'3'
         DC    A(Q00006)
         DC    F'1'
P00054   DC    F'6'
P00055   DC    A(T00012)
         DC    F'8'
         DC    F'1'
         DC    A(T00016)
         DC    F'0'
P00056   DC    F'6'
         DC    A(Q00007)
P00057   DC    A(T00015)
         DC    F'14'
         DC    A(Q00008)
         DC    F'13'
P00058   DC    F'10'
P00059   DC    F'6'
         DC    A(T00015)
P00060   DC    A(T00014)
         DC    F'6'
         DC    A(Q00009)
         DC    F'6'
P00061   DC    A(T00014+6)
         DC    F'6'
         DC    A(Q00010)
         DC    F'6'
P00062   DC    A(T00014)
         DC    A(T00013)
         DC    XL1'80',FL3'6'
P00064   DC    A(T00014)
         DC    XL1'80',FL3'6'
         DS    XL4
C00028   DC    V(F77STRCP)
C00032   DC    V(F77FMTLM)
C00034   DC    V(F77RDBI)
C00035   DC    F'1'
C00037   DC    F'-1'
C00038   DC    F'2'
C00041   DC    V(F77RDI)
C00042   DC    V(F77RDEND)
C00046   DC    V(EXIT)
C00048   DC    V(F77WRBEG)
C00050   DC    V(F77WRI)
C00051   DC    V(F77WREND)
C00063   DC    V(SHOWA)
C00065   DC    V(SHOWS)
C00066   DC    V(SHOW1)
Q00004   DC    C'('' >ERR '',2I3)'
Q00007   DC    C'('' >W '',I4)'
Q00001   DC    C'(I5 '
Q00002   DC    C' )'
Q00003   DC    C'   67   '
Q00005   DC    C'(I4'
Q00006   DC    C')'
Q00008   DC    C'('' >S'',I3)XYZ'
Q00009   DC    C'('' >A'''
Q00010   DC    C',2I3) '
* SHOWA
SHOWA    CSECT
         USING *,15
         B     L00070
         DC    AL1(5),CL7'SHOWA'
L00070   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00071
L00072   DC    A(S00067)
L00071   L     15,L00072
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00067,13
         ST    1,S00067+72
L00068   DS    0H
         L     3,0(,1)
         LR    0,3
         ST    0,P00073+4
         LA    1,P00073
         L     15,C00074
         BALR  14,15
         LA    1,P00075
         L     15,C00076
         BALR  14,15
         LA    1,P00077
         L     15,C00076
         BALR  14,15
         L     15,C00078
         BALR  14,15
         LA    0,0
L00069   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00067   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00073   DC    F'6'
         DC    A(0)
P00075   DC    F'12'
P00077   DC    F'34'
C00074   DC    V(F77WRBEG)
C00076   DC    V(F77WRI)
C00078   DC    V(F77WREND)
* SHOWS
SHOWS    CSECT
         USING *,15
         B     L00082
         DC    AL1(5),CL7'SHOWS'
L00082   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00083
L00084   DC    A(S00079)
L00083   L     15,L00084
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00079,13
         ST    1,S00079+72
L00080   DS    0H
         L     3,0(,1)
         LR    0,3
         ST    0,P00085+4
         LA    1,P00085
         L     15,C00086
         BALR  14,15
         LA    1,P00087
         L     15,C00088
         BALR  14,15
         LA    1,P00089
         L     15,C00088
         BALR  14,15
         L     15,C00090
         BALR  14,15
         LA    0,0
L00081   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00079   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00085   DC    F'6'
         DC    A(0)
P00087   DC    F'56'
P00089   DC    F'78'
C00086   DC    V(F77WRBEG)
C00088   DC    V(F77WRI)
C00090   DC    V(F77WREND)
* SHOW1
SHOW1    CSECT
         USING *,15
         B     L00094
         DC    AL1(5),CL7'SHOW1'
L00094   STM   14,12,12(13)
         BALR  12,0
         USING *,12
         DROP  15
         B     L00095
L00096   DC    A(S00091)
L00095   L     15,L00096
         ST    13,4(,15)
         ST    15,8(,13)
         MVC   76(4,15),76(13)
         LR    13,15
         USING S00091,13
         ST    1,S00091+72
L00092   DS    0H
         L     3,0(,1)
         LR    0,3
         ST    0,P00097+4
         LA    1,P00097
         L     15,C00098
         BALR  14,15
         LA    1,P00099
         L     15,C00100
         BALR  14,15
         LA    1,P00101
         L     15,C00100
         BALR  14,15
         L     15,C00102
         BALR  14,15
         LA    0,0
L00093   DS    0H
         L     13,4(,13)
         L     14,12(,13)
         LM    2,12,28(13)
         SR    15,15
         BR    14
         DROP  12
S00091   DS    0D
         DS    18F
         DS    F
         DS    F
         DC    X'4E000000',F'0'
         DC    D'0'
         DS    D
         DS    8D
         DS    D
P00097   DC    F'6'
         DC    A(0)
P00099   DC    F'90'
P00101   DC    F'11'
C00098   DC    V(F77WRBEG)
C00100   DC    V(F77WRI)
C00102   DC    V(F77WREND)
FMTS     COM
         DS    0D
         DS    XL6
F77@GO   CSECT
         L     15,8(,15)
         BR    15
         DS    0F
         DC    V(@@CRT0)
         END   F77@GO
