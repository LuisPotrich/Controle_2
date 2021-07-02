clear 
clc
close
filename = "Item_4.zcos";
scs_m = xcosDiagramToScilab(filename),
// Metodo Z&N  Malha Aberta
K = 10;
tau = 15.3;
T = 1;
t1 = 2;
t2 = 10;
Kp1 = (tau/(K*T));     Ki1 = 0;            Kd1 = 0;
Kp2 = (0.9*tau/(K*T)); Ki2 = Kp2/(3.33*T); Kd2 = 0;
Kp3 = (1.2*tau/(K*T)); Ki3 = Kp3/(2*T);    Kd3 = Kp3*0.5*T;
scs_m.props.context = ["K" "tau" "T" "Kp1" "Kd1" "Ki1" ...
"Kp2" "Kd2" "Ki2" "Kp3" "Kd3" "Ki3" "Vi=0" "Vf=1"...
"satp=10^15" "satm=-10^15" "rA=0" "rB=0" "Tf=70"];
xcos_simulate(scs_m, 4);

