clear 
clc
close
filename= "C:/Users/dudup/Desktop/Controle_2/Trabalho 1/Pasta/Generico_1_ordem.zcos";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses 3 context variables :
//  K : ganho em regime permanente
//  T : 
// tau : 
// TF : valor final de simulacao
// Kd : PID Derivative
// Kp : PID Proportional
// Ki : PID Integral
// Vi : Valor inicial
// Vf : Amplitude do degrau aplicado
// Tm : Tempo morto

// Change the final time value
scs_m.props.context = ["K=2" "tau=2" "T=1" "Kd=.8" "Kp=.6" "Ki=.7" "Vi=0" "Tm=0" "Vf=1" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')

