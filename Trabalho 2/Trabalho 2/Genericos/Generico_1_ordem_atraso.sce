clear 
clc
close
filename= "C:/Users/dudup/Desktop/Controle_2/Trabalho 2/Genericos/Generico_1_ordem_atraso.zcos";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses many context variables :
//    T : Tempo morto
//    K : ganho em regime permanente
//  tau : Constante de tempo
//   Tf : valor final de simulacao
//   Kd : PID Derivative
//   Kp : PID Proportional
//   Ki : PID Integral
//   Vi : Valor inicial
//   Vf : Amplitude do degrau aplicado
// satp : Limite superior de saturação
// satm : Limite inferior de saturação
//   rA : Valor minimo do ruido
//   rB : rA + rB é o valor maximo do ruido

// Change the final time value
scs_m.props.context = ["K=0.5" "tau=5" "T=2" "Kd=0" "Kp=0" "Ki=0" "Vi=0" "Vf=1" "satp=10^15" "satm=-10^15" "rA=0" "rB=0" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')

