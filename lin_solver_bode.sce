clear;
xdel(winsid());
clc;
// Solver de sistejmas lineares

//Controlador (compensador no domínio da frequência)
kc = 490; //Ganho do controlador
ac = 0.099; //Parâmetro "a" do controlador (a*T para atraso ou avanço, aT e T/a para atraso e avanço)
Tc = 0.862; //Parâmetro "T" do controlador (0 -> não controlado)

//(Tc2/a) + 1
Tc2 = 2.2 //Parâmetro "T2" do controlador atraso e avanço de fase (0 -> apenas atraso ou avanço)

//Sistema
ks = 1; //ganho do sistema em malha aberta
zs = []; //zeros
ps = [-1,-1,-10]; //polos
T_pade = 0; //Atraso puro de tempo (aproximação de padé (1,1))

malha_fechada = %f;
t_max = 50; //Tempo máximo de simulação



//-------------------------------------------------------------------
// Montagem da FT do sistema
s = %s; //variável da FT

zs = -1*zs;
ps = -1*ps;

if length(zs)==0 then
    num = ks;
else
    num = ks * prod(s+zs);
end

if length(ps)==0 then
    den = 1;
else
    den = prod(s+ps);
end

sys = syslin('c', num, den);

if T_pade>0 then
    num = (-T_pade*s + 2);
    den = (T_pade*s + 2);
    pade = syslin('c', num, den);
    sys = pade * sys
end

sys_org = sys

//Aplicação do controlador
if Tc2>0 then
    num = (Tc2*s + 1);
    den = ((Tc2/ac)*s + 1);
    cont2 = syslin('c', num, den);
    sys = cont2 * sys;
end

if Tc > 0 then
    num = (Tc*s + 1);
    den = (ac*Tc*s + 1);
    cont = syslin('c', num, den);
    sys = cont * sys;
end

if kc>0 then
    sys = sys*kc
elseif kc==0 then
    kc = 1
end


function sys_mf = close_loop(sys_ma)
    sys_mf = sys/(1+sys)
endfunction

sys_ma = sys
if malha_fechada then
    sys = close_loop(sys)
end

//Plot do diagrama de bode
scf(0); clf();
bode([sys_org; sys], 0.01, 100, ['Original'; 'Controlado'], 'rad');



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

deff('u=ramp(t,k)', 'u=k.*t')
deff('u=const(t,k)', 'u=k + 0.*t')

t = 0:0.01:t_max;

//Plot malha fechada
y = csim('step', t, close_loop(sys_ma));
yf_mf = horner(close_loop(sys_ma),0);
scf(1); clf();
plot(t, yf_mf, 'r:');
plot(t, y, 'b');
xgrid()

//Plot malha aberta
y = csim('step', t, sys_ma);
scf(2); clf();
plot(t, y, 'b');
// plot(t, const(t, ks*kc), 'k');
xgrid()

Mp = max(y)/yf - 1
zeta_est = sqrt((log(Mp))^2/(%pi^2 + log(Mp)^2))
