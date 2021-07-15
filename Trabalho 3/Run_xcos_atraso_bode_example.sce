clear
xdel(winsid())
clc
filename1 = "malha_aberta_bode.zcos";
scs_ma=xcosDiagramToScilab(filename1),
filename2 = "malha_fechada_bode.zcos";
scs_mf=xcosDiagramToScilab(filename2),
filename3 = "malha_fechada_avanco_bode.zcos";
scs_mc=xcosDiagramToScilab(filename3),

//This diagram uses 3 context variables :
//  Amplitude : Amplitude do degrau aplicado
//  zeta : Coeficiente de amortecimento
//  wn : Frequência natural
//  K : ganho em regime permanente
// TF : valor final de simulação
// Kp : Ganho proporcional
// Ki : Ganho integral
// KD :Ganho derivativo

//Projeto do vídeo Projeto LR: Avanço de Fase (ELT009, ELT035) do professor Luis Aguirre
//Link: https://www.youtube.com/watch?v=ebjz9HCZxm4&feature=youtu.be

// Especificações de projeto
// e_p <= 0,1 - Erro de posição em estado estacionário
// Mp <= 10% - Sobressinal máximo
// Ts </ 2s - Tempo de acomodação
e_p = 0.1;

//Parâmetros do sistema:
//Exemplo de pólos reais
p1 = -1; // polo 1
p2 = 0; // polo 2
K=1;

s=%s;
num=K 
den=(s-p1)*(s-p2);
wn = sqrt(p1*p2);
zeta = -(p1+p2)/(2*wn);
sys=syslin('c', num/den);

//Relações de sistema de segunda ordem subamortecido:
Ts = 4/(zeta*wn);
if zeta<1 then
    Mp = exp((-%pi*zeta)/sqrt(1-zeta^2));
else
    Mp = 0;
end

// Considerando apenas um ganho proporcional 
// e_p = 1/(1+Kp); // Kp é o ganho de posição da malha aberta.
// Kp = lim(K->inf) K G(s) e Kc é o granho do controlador proporcional
Y_final = horner(sys,0);
//Kc = (1/e_p-1)/Y_final;
Kc=50;

// Sistema em malha fechada
sys_mf = Kc*sys/(1+Kc*sys); // Calcula a função de transferencia em malha fechada
coef = coeff(sys_mf(3));
wn_mf = sqrt(coef(3));
zeta_mf = coef(2)/(2*wn_mf);

//Relações de sistema de segunda ordem subamortecido em malha fechada:
Ts_mf = 4/(zeta_mf*wn_mf);
if zeta_mf<1 then
    Mp_mf = exp((-%pi*zeta_mf)/sqrt(1-zeta_mf^2));
else
    Mp_mf = 0;
end

////Simulação do Sistema
Amplitude = 1;
Tf=20;

//Pólos do compensador
//Exemplo
zc = -14.3;
pc = -803.3;

//Modelo do compensador
Kca = Kc;
numc=Kca*(1 -zc*s);
denc=(1-pc*s);
sysc=syslin('c', numc/denc);

scs_ma.props.context = ["Amplitude" "zeta" "wn" "K" "Tf" ];
xcos_simulate(scs_ma, 4);
//figure(1)
//plot(Yma.time,Yma.values);

scs_mf.props.context = ["Amplitude" "zeta" "wn" "K" "Kc" "Tf"];
xcos_simulate(scs_mf, 4);
//figure(2)
//plot(Y.time,Y.values);

scs_mc.props.context = ["Amplitude" "zeta" "wn" "K" "Kca" "zc" "pc" "Tf" ];
xcos_simulate(scs_mc, 4);
//figure(3)
//plot(Yc.time,Yc.values);

figure(1)
plot(Yma.time,Yma.values,'b',Y.time,Y.values,'m',Yc.time,Yc.values,'r');

n = linspace(0,1,100);
for i = 1:100
    zetai = n(i);
    Mpv(i) = exp((-%pi*zetai)/sqrt(1-zetai^2));
end
figure(2)
plot(n,Mpv);


// Plotando o lugar das raízes
figure(3)
evans(sys);
mtlb_axis([-10 10 -10 10]);


// Plotando o lugar das raízes com compensador
sys_c = sysc*sys;
sys_mf = (sysc*sys)/(1+sysc*sys);
figure(4)
evans(sys_c);
mtlb_axis([-10 10 -10 10]);

// Plotando o diagrama de Bodes
figure(5)
bode(sys, 0.0001, 1, "rad");

// Plotando o diagrama de Bodes com ganho Kc
sysKc = Kc*sys
figure(6)
bode([sys; sysKc], 0.00001, 1, ['h1'; 'h2'], "rad");

// Plotando o diagrama de Bodes com ganho Kc
figure(7)
bode([sys; sysc; sys_c], 0.00001, 1, ['h1'; 'h2'; 'h3'], "rad");


