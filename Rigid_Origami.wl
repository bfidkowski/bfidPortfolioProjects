


(* ::Input:: *)
(*H1 = {{1,0,0},{0,1,0},{-1,0,0}, {0,-1,0}};*)
(*H2 = {{0,1,0},{-2,1,0},{-2,0,0},{-1,0,0}};*)
(*H3 = {{-1,0,0},{-2,0,0},{-2,-2,0},{-1,-2,0}};*)
(*H4 = {{-1,0,0},{-1,-2,0},{0,-2,0},{0,-1,0}};*)
(*H5 = {{0,-1,0},{0,-2,0},{2,-2,0},{2,-1,0}};*)
(*H6 = {{0,-1,0},{2,-1,0},{2,0,0},{1,0,0}};*)
(*H7 = {{1,0,0},{2,0,0},{2,2,0},{1,2,0}};*)
(*H8 = {{1,0,0},{1,2,0},{0,2,0},{0,1,0}};*)
(*H9 = {{-2,2,0},{-2,1,0},{0,1,0},{0,2,0}};*)


(* ::Input:: *)
(**)


(* ::Input:: *)
(*rZ[t_] := ({*)
(* {Cos[t], -Sin[t], 0, 0},*)
(* {Sin[t], Cos[t], 0, 0},*)
(* {0, 0, 1, 0},*)
(* {0, 0, 0, 1}*)
(*})*)
(*rY[t_] := ({*)
(* {Cos[t], 0, -Sin[t], 0},*)
(* {0, 1, 0, 0},*)
(* {Sin[t], 0, Cos[t], 0},*)
(* {0, 0, 0, 1}*)
(*})*)
(*rX[t_] := ({*)
(* {1, 0, 0, 0},*)
(* {0, Cos[t], -Sin[t], 0},*)
(* {0, Sin[t], Cos[t], 0},*)
(* {0, 0, 0, 1}*)
(*})*)
(*T[a_, b_, c_] := ({*)
(* {1, 0, 0, a},*)
(* {0, 1, 0, b},*)
(* {0, 0, 1, c},*)
(* {0, 0, 0, 1}*)
(*})*)
(*Chonky[H_] := ({*)
(* {H[[1,1]], H[[1,2]], H[[1,3]], 1},*)
(* {H[[2,1]], H[[2,2]], H[[2,3]], 1},*)
(* {H[[3,1]], H[[3,2]], H[[3,3]], 1},*)
(* {H[[4,1]], H[[4,2]], H[[4,3]], 1}*)
(*})*)
(*UnChonky[H_] := ({*)
(* {H[[1,1]], H[[1,2]], H[[1,3]]},*)
(* {H[[2,1]], H[[2,2]], H[[2,3]]},*)
(* {H[[3,1]], H[[3,2]], H[[3,3]]},*)
(* {H[[4,1]], H[[4,2]], H[[4,3]]}*)
(*})*)
(*t = ArcTan[-((8 (Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r])),(Csc[r]^3 (-Cos[r]+Cos[3 r]+4 Sqrt[2] Sqrt[Sin[r]^4]))/(2+Cot[r]^2)];*)
(*s = ArcTan[-((2 (Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r])),(Csc[r] (-Sqrt[2]+Cot[r] Csc[r] Sqrt[Sin[r]^4]))/(2+Cot[r]^2)];*)


(* ::Input:: *)
(**)
(*Manipulate[Graphics3D[{StandardBlue, Polygon[H1],*)
(*Polygon[UnChonky[T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . #&/@Chonky[H2]]],*)
(*Polygon[UnChonky[T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[ArcTan[(2 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r] (Sqrt[2]+Cot[r] Csc[r] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . #&/@Chonky[H3]]],Polygon[UnChonky[T[-1,0,0] . rZ[-Pi/4] . rX[ArcTan[(8 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r]^3 (Cos[r]-Cos[3 r]+4 Sqrt[2] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . rZ[Pi/4] . T[1,0,0] . #&/@Chonky[H4]]], Polygon[UnChonky[UnChonky[T[1,0,0] . rZ[-3*Pi/4] . rX[-r] . rZ[3*Pi/4] . T[-1,0,0] . T[0,-1,0] . rX[ArcTan[(2 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r] (Sqrt[2]+Cot[r] Csc[r] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . T[0,1,0] . #&/@Chonky[H5]]]], Polygon[UnChonky[T[1,0,0] . rZ[-3*Pi/4] . rX[-r] . rZ[3*Pi/4] . T[-1,0,0] . #&/@Chonky[H6]]],Polygon[UnChonky[T[1,0,0] . rZ[-3*Pi/4] . rX[-r] . rZ[3*Pi/4] . T[-1,0,0] . rX[ArcTan[(2 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r] (Sqrt[2]+Cot[r] Csc[r] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . #&/@Chonky[H7]]], Polygon[UnChonky[T[1,0,0] . rZ[-Pi/4] . rX[ArcTan[(8 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r]^3 (Cos[r]-Cos[3 r]+4 Sqrt[2] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . rZ[Pi/4] . T[-1,0,0] . #&/@Chonky[H8]]], Polygon[UnChonky[T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[ArcTan[(2 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r] (Sqrt[2]+Cot[r] Csc[r] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . T[0,-1,0] . #&/@Chonky[H9]]] }, *)
(*PlotRange ->{{-2,2}, {-2,2},{-2,2}}], {{r,0.001}, 0.001, Pi}]*)


(* ::Input:: *)
(*VideoScreenCapture[EvaluationNotebook[]]*)



(* ::Input:: *)
(*Solve[{T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[t] . T[0,-1,0] . {0,2,0,1} == T[1,0,0] . rZ[-Pi/4] . rX[s] . rZ[Pi/4] . T[-1,0,0] . {0,2,0,1},T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[t] . T[0,-1,0] . {0,1.5,0,1} == T[1,0,0] . rZ[-Pi/4] . rX[s] . rZ[Pi/4] . T[-1,0,0] . {0,1.5,0,1}}, {s, t}]*)


(* ::Input:: *)
(*T[1,0,0] . rZ[-Pi/4] . rX[s] . rZ[Pi/4] . T[-1,0,0] . {0,2,0,1}*)


(* ::Input:: *)
(*T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[t] . T[0,-1,0] . {0,2,0,1}*)


(* ::Input:: *)
(*Simplify[Solve[{T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-2,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-2,0,1}, T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-1,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-1,0,1} }, {t,s}]]*)


(* ::Input:: *)
(*Simplify[Solve[{T[-1,0,0] . rZ[-Pi/4] . rX[ArcTan[(8 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r]^3 (Cos[r]-Cos[3 r]+4 Sqrt[2] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . rZ[Pi/4] . T[1,0,0] . rY[q] . {2,-1,0,1} == T[1,0,0] . rZ[-3*Pi/4] . rX[s] . rZ[3*Pi/4] . T[-1,0,0] . {2,-1,0,1}, T[-1,0,0] . rZ[-Pi/4] . rX[ArcTan[(8 (-Cos[r]+Sqrt[2] Sqrt[Sin[r]^4]))/(-3+Cos[2 r]),-((Csc[r]^3 (Cos[r]-Cos[3 r]+4 Sqrt[2] Sqrt[Sin[r]^4]))/(2+Cot[r]^2))]] . rZ[Pi/4] . T[1,0,0] . rY[q] . {1,-1,0,1} == T[1,0,0] . rZ[-3*Pi/4] . rX[s] . rZ[3*Pi/4] . T[-1,0,0] . {1,-1,0,1}},{q,s}]]*)


(* ::Input:: *)
(*Simplify[Solve[{T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-2,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-2,0,1}, T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-1,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-1,0,1} }, {t,s}]]*)


(* ::Input:: *)
(*Simplify[Solve[{T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-2,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-2,0,1}, T[-1,0,0] . rZ[-Pi/4] . rX[t] . rZ[Pi/4] . T[1,0,0] . {-1,-1,0,1} ==T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . rX[s] . {-1,-1,0,1} }, {t,s}]]*)


(* ::Input:: *)
(*Solve[{T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[t] . T[0,-1,0] . {0,2,0,1} == T[1,0,0] . rZ[-Pi/4] . rX[s] . rZ[Pi/4] . T[-1,0,0] . {0,2,0,1},T[-1,0,0] . rZ[Pi/4] . rX[r] . rZ[-Pi/4] . T[1,0,0] . T[0,1,0] . rX[t] . T[0,-1,0] . {0,1.5,0,1} == T[1,0,0] . rZ[-Pi/4] . rX[s] . rZ[Pi/4] . T[-1,0,0] . {0,1.5,0,1}}, {s, t}, VerifySolutions -> False]*)


(* ::Input:: *)
(*Solve[{r+2 == x , x+r == 5}, {x,r}]*)


(* ::Input:: *)
(*T[1,0,0] . rZ[Pi/4] . rX[Pi/4] . rZ[-Pi/4] . T[1,0,0] . Chonky[H2]*)


(* ::Input:: *)
(*Chonky[H2]*)


(* ::Input:: *)
(*T[1,0,0] . #&/@Chonky[H2]*)






(* ::Input:: *)
(*Simplify[Sqrt[z^2+2z]]*)
