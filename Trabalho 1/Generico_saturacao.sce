clear 
clc
close
filename= "C:/Users/dudup/Desktop/Controle_2/Trabalho 1/Pasta/Generico_saturacao.zcos";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses 3 context variables :
// zeta : Coeficiente de amortecimento
// Wn : Frequência natural
//  K : ganho em regime permanente
// TF : valor final de simulacao
// Kd : PID Derivative
// Kp : PID Proportional
// Ki : PID Integral
// Vi : Valor inicial
// Vf : Amplitude do degrau aplicado
// Tm : Tempo morto
// satp : saturacao superior
// satm : saturacao inferior


// Change the final time value
scs_m.props.context = ["K=1" "Wn=2" "zeta=0.7" "Kd=1" "Kp=1" "Ki=1" "Vi=0" "Tm=0" "Vf=1" "satp=0.8" "satm=-0.8" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')

