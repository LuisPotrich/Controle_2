clear
clc
close
filename1 = "ss_exemplo_malha_fechada.zcos";
scs_mf=xcosDiagramToScilab(filename1),
filename2 = "ss_exemplo_malha_fechada_observador_testes.zcos";
scs_mo=xcosDiagramToScilab(filename2),

A = [-1 1;1 -2];
B = [1 ; 0];
C = [1 0 ; 0 1];// modificado para full state, C = [1 0 ] é o original
Co = [1 0];// modificado para full state, C = [1 0 ] é o original
D = [0 0];
O = [5 ; -5];
Tf = 5;
K = [-3 -1]
L = [8 ; 13]
scs_mf.props.context = ["A" "B" "C" "D" "O" "K" "Tf"];
xcos_simulate(scs_mf, 4);
scs_mo.props.context = ["A" "B" "C" "D" "O" "K" "L" "Tf"];
xcos_simulate(scs_mo, 4);

figure(1)
plot(Ys.time,Ys.values,'k',Yo.time,Yo.values,'b');



