// Para usar o programa selecionar (trocando a linha 7 de filename) 
// o programa que será usado

clear 
clc
close
filename= "C:/Users/dudup/Desktop/Controle_2/Trabalho 1/Genericos/Generico_...";
scs_m=xcosDiagramToScilab(filename),

//This diagram uses many context variables :
//    T : Tempo morto
//      ... /Genericos/Generico_1_ordem.zcos
//    K : ganho em regime permanente
//  tau : Constante de tempo
//      ... /Genericos/Generico_2_ordem.zcos
//    K : Ganho em regime permanente
//   Wn : Frequencia natural
// zeta : Coeficiente de amortecimento
//      ... /Genericos/Generico_EDO.zcos
//    a : Constante que multiplica s
//    b : Constante do numerador      _Y_ =  ______c______
//    c : Constante do denominador     U     s^2 + as + b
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
scs_m.props.context = ["K=1" "tau=1" "Wn=2" "zeta=0.7" "a=1" "b=1" "c=1" "T=1" "Kd=1" "Kp=1" "Ki=1" "Vi=0" "Vf=1" "satp=10^15" "satm=-10^15" "rA=0" "rB=0" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')

