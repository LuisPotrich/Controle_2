clear
clc
close
filename1 = "ss_exemplo_malha_fechada_tracking.zcos";
scs_ma=xcosDiagramToScilab(filename1),
A = [0 1;-3 -5];
B = [0 ; 1];
C = [1 0 ; 0 1];// modificado para full state, C = [1 0 ] é o original
D = [0];
O = [0 ; 0];
Tf = 4;
K1 = 180.06;
K2 = 11.00;
KN = 0;
//Ir = 1;
Ir = 166.67;
K = [K1 K2];
Amplitude = 2; //Sistema SiSO
scs_ma.props.context = ["Amplitude" "A" "B" "C" "D" "O" "K1" "K2" "Amplitude" "Tf"];
xcos_simulate(scs_ma, 4);
figure(1)
plot(Y.time,Y.values(:,1));



