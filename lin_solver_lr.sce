clear;
xdel(winsid());
clc;
// Solver de sistejmas lineares

//Características do sistema
k = 10; //ganho do sistema em malha aberta
z = [-0.301]; //zeros
p = [-0.1,-5,-4.56,-0.44]; //polos
T_pade = 2; //Atraso puro de tempo (aproximação de padé (1,1))

malha_fechada = %t;
t_max = 50; //Tempo máximo de simulação



// Montagem da FT
s = %s; //variável da FT

z = -1*z;
p = -1*p;

if length(z)==0 then
    num = k;
else
    num = k * prod(s+z);
end

if length(p)==0 then
    den = 1;
else
    den = prod(s+p);
end

sys = syslin('c', num, den);

if T_pade>0 then
    pade = (-T_pade*s+2)/(T_pade*s+2)
    sys = pade*sys
end

sys_ma = sys
if malha_fechada then
    sys = sys/(1+sys)
end

//Plot do lugar das raízes
figure(1);
evans(sys);
xgrid();



// Análise do sistema de segunda ordem
aux_coef = coeff(sys(3))
wn = sqrt(aux_coef(1));
zeta_aprox = (aux_coef(2))/(2*wn);
Ts = 4/(zeta_aprox*wn);


// Análise de sistema de qualquer ordem
yf = horner(sys,0);

kp = horner(sys_ma,0);
e_p = 1/(1+kp);

kv = horner(sys_ma*s,0);
e_v = 1/kv

t = 0:0.01:t_max;
y = csim('step', t, sys);
figure(2);
plot(t, y);
xgrid()

Mp = max(y)/yf - 1
zeta_est = sqrt((log(Mp))^2/(%pi^2 + log(Mp)^2))
