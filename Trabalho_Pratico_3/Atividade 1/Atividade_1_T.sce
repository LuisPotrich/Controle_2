clear
xdel(winsid())
clc
filename = "C:\Users\dudup\Documents\GitHub\controle2\Trabalho_Pratico_3\Atividade 1\Atividade_1_T.zcos";
scs=xcosDiagramToScilab(filename),

Vf = 1; Vi = 1; Wn = 1; zeta = 0.5; K = 1.5; T = 0.5; a = .4; Kc = 1;
Tf = 15;

scs.props.context = ["Vf" "Vi" "zeta" "Wn" "K" "Kc" "a" "T" "Tf" ];
xcos_simulate(scs, 4);

// Plot entrada e saida
figure(1)
plot(Y.time,Y.values,'b',U.time,U.values,'k');
