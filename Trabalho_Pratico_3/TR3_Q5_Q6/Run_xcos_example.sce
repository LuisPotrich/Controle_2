clear 
xdel(winsid());
clc
close
filename= "C:\Users\jlsuc\Google Drive\Engenharia Elétrica\Período Emergencial\2021-1\Controle II\Atividades\Trabalho Prático 3\6.3_CR.zcos";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses 3 context variables :
//  Amplitude : Amplitude do degrau aplicado
//  zeta : Coeficiente de amortecimento
//  wn : Frequência natural
//  K : ganho em regime permanente
// TF : valor final de simulação

// Change the final time value
scs_m.props.context = ["Amplitude=1" "Tf=100"];
xcos_simulate(scs_m, 4);
scf(1); clf();
plot(Yc.time,Yc.values,'b');
xgrid();

//Calculando índices de desempenho
ISE = Ec.values'*Ec.values;
IAE = sum(abs(Ec.values));
ITSE = Ec.values'*diag(Ec.time)*Ec.values;
ITAE = Ec.time'*abs(Ec.values)


disp('IAE = ',IAE);
disp('ISE = ',ISE);
disp('ITAE = ',ITAE);
disp('ITSE = ',ITSE);

