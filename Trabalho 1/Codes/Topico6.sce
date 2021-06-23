clear   
clc
close
filename= "C:/Users/dudup/Desktop/Controle_2/Trabalho 1/Pasta/Topico6.zcos";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses 3 context variables :
// TF : valor final de simulacao
// Kd : PID Derivative
// Kp : PID Proportional
// Ki : PID Integral
// Vi : Valor inicial
// Vf : Amplitude do degrau aplicado
// Tm : Tempo morto

// Change the final time value
scs_m.props.context = ["a=2" "b=2" "c=4" "Kd=1" "Kp=1" "Ki=1" "Vi=0" "Tm=0" "Vf=1" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')

