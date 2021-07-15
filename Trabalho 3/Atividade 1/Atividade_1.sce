clear
xdel(winsid())
clc
filename = "Atividade_1.zcos";
scs=xcosDiagramToScilab(filename),

Vf = 1;
Tf=30;
K=1;
e_p = 1/(1+K);
p1 = -0.13; // polo 1
p2 = -0.88; // polo 2
s=%s;
num=K 
den=(s-p1)*(s-p2);
wn = sqrt(p1*p2);
zeta = -(p1+p2)/(2*wn);
sys=syslin('c', num/den);
Ts = 4/(zeta*wn);
if zeta<1 then
    Mp = exp((-%pi*zeta)/sqrt(1-zeta^2));
else
    Mp = 0;
end
Yfinal = horner(sys,0);
Kc = (1/e_p-1)/Yfinal;
sysmf = Kc*sys/(1+Kc*sys);
coef = coeff(sysmf(3));
wnmf = sqrt(coef(3));
zetamf = coef(2)/(2*wnmf);

//Relações de sistema de segunda ordem subamortecido em malha fechada:
Tsmf = 4/(zetamf*wnmf);
if zetamf<1 then
    Mpmf = exp((-%pi*zetamf)/sqrt(1-zetamf^2));
else
    Mpmf = 0;
end

z1 = -14.3;
p1 = -80.3;

numc=Kc*(1 -z1*s);
denc=(1-p1*s);
sysc=syslin('c', numc/denc);

scs.props.context = ["Vf" "zeta" "wn" "K" "Kc" "z1" "p1" "Tf" ];
xcos_simulate(scs, 4);

// Plot entrada e saida
figure(1)
plot(Y.time,Y.values,'b',U.time,U.values,'k');

n = linspace(0,1,100);
for i = 1:100
    zetai = n(i);
    Mpv(i) = exp((-%pi*zetai)/sqrt(1-zetai^2));
end

figure(2)
plot(n,Mpv);

figure(3)
evans(sys);
mtlb_axis([-10 10 -10 10]);

// Plotando o lugar das raízes com compensador
sysc = sysc*sys;
sysmf = (sysc*sys)/(1+sysc*sys);
figure(4)
evans(sysc);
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
bode([sys; sysc; sysc], 0.00001, 1, ['h1'; 'h2'; 'h3'], "rad");

