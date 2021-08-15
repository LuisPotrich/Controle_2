clear
clc
close
filename1 = "ss_exemplo_malha_aberta.zcos";
scs_ma=xcosDiagramToScilab(filename1),
A = [0 1;-45.7 -7.99];
B = [0 ; 1];
C = [1 0 ; 0 1];
D = [0];
Tf = 4;
scs_ma.props.context = ["Amplitude" "A" "B" "C" "D" "Tf" ];
xcos_simulate(scs_ma, 4);
figure(1)
plot(Y.time,Y.values(:,1));



