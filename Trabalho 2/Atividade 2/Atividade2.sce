clear 
clc
close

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
escolha2 = 2;
num_select = 0;
K=1; tau=1; Wn=2; zeta=0.7; a=1; b=1; c=1;T=0; Kd=1;
Kp=1; Ki=1; Vi=0; Vf=1; satp=10^15; satm=-10^15;
while num_select == 0
    disp('Qual o sistema que será utilizado?')
    disp('1 Para primeira ordem')
    disp('2 Para segunda ordem')
    disp('3 Para EDO')
    escolha = input('- ')
    switch escolha
    case 1 then
        while num_select == 0
            clc
            disp('Deseja aplicar atraso?')
            disp('1 para sim')
            disp('2 para nao')
            escolha2 = input('- ')
            switch escolha2
            case 1 then
                filename= "Generico_1_ordem_atraso.zcos";
                scs_m=xcosDiagramToScilab(filename),
                num_select = 1;
            case 2 then
                filename= "Generico_1_ordem.zcos";
                scs_m=xcosDiagramToScilab(filename),
                num_select = 1;
            end
        end
    case 2 then
        while num_select == 0
            clc
            disp('Deseja aplicar atraso?')
            disp('1 para sim')
            disp('2 para nao')
            escolha2 = input('- ')
            switch escolha2
            case 1 then
                filename= "Generico_2_ordem_atraso.zcos";
                scs_m=xcosDiagramToScilab(filename),
                num_select = 1;
            case 2 then
                filename= "Generico_2_ordem.zcos";
                scs_m=xcosDiagramToScilab(filename),
                num_select = 1;
            end
        end
    case 3 then
        filename= "Generico_EDO.zcos";
        scs_m=xcosDiagramToScilab(filename),
        num_select = 1;
    else
        clc
        disp('Por favor, valor apenas numerico sendo 1, 2 ou 3 apenas')
        disp(' ')
    end
end
clear num_select
clc
res = 0;
disp('Use apenas valore numericos com casa decimal separada',...
'por ponto (.)')

while (res == 0)
    switch escolha
    case 1 then
        disp('Qual o valor do ganho em regime permanente (K)?')
        K = input('- ');
        disp('Qual o valor da constante de tempo (tau)?')
        tau = input('- ')
        if isnum(string(K))
            if isnum(string(tau))
                res = 1;
            end
        end
        
    case 2 then
        disp('Qual o valor do ganho em regime permanente (K)?')
        K = input('- ');
        disp('Qual o valor do coeficiente de amortecimento (zeta)?')
        zeta = input('- ')
        disp('Qual o valor da frequencia natural (Wn)?')
        Wn = input('- ')
        if isnum(string(K))
            if isnum(string(zeta))
                if isnum(string(Wn))
                    res = 1;
                end
            end
        end
    case 3 then
        disp('O sistema é dado por c/(s^2+as+b)')
        disp('Qual o valor da constante a?')
        K = input('- ');
        disp('Qual o valor da constante b?')
        zeta = input('- ')
        disp('Qual o valor da constante c?')
        Wn = input('- ')
        if isdigit(string(a))
            if isdigit(string(b))
                if isdigit(string(c))
                    res = 1;
                end
            end
        end
    end
    if (res == 0)
        clc
        disp('Por favor, use apenas valore numericos com casa',...
        'decimal separada por ponto (.)')
        disp(' ')
    end
end

if (escolha2 == 1) then
    while (res == 1)
        clc
        disp('Use apenas valore numericos com casa decimal separada',...
        'por ponto (.)')
        disp('Qual será o atraso?')
        T = input('- ')
        if isdigit(string(1000*T))
            res = 0;
        end
    end
else
    res = 0;
end

while (res == 0)
    clc
    disp('Use apenas valore numericos com casa decimal separada',...
    'por ponto (.)')
    disp('Qual será o valor do proporcional? (1 para o valor padrao)')
    Kp = input('- ')
    if isdigit(string(1000*Kp))
        res = 1;
    end
end


while (res == 1)
    clc
    disp('Use apenas valore numericos com casa decimal separada',...
    'por ponto (.)')
    disp('Qual será o valor do integral? (1 para o valor padrao)')
    Ki = input('- ')
    if isdigit(string(1000*Ki))
        res = 0;
    end
end

while (res == 0)
    clc
    disp('Use apenas valore numericos com casa decimal separada',...
    'por ponto (.)')
    disp('Qual será o valor do derivativo? (1 para o valor padrao)')
    Kd = input('- ')
    if isdigit(string(1000*Kd))
        res = 1;
    end
end

while (res == 1)
    clc
    disp('Use apenas S e N maiúsculos')
    disp('Deseja acrescentar saturação?')
    temp = input('- ','string')
    if (temp == 'S')
        temp2 = 0;
        while (temp2 == 0)
            clc
            disp('Use apenas valore numericos com casa decimal',...
            'separada por ponto (.)')
            disp('Qual será o valor superior da saturação? ')
            disp('(use - para representar valores positivo)')
            satp = input('- ')
            if isdigit(string(1000*satp))
                temp2 = 1;
            end
        end
        while (temp2 == 1)
            clc
            disp('Use apenas valore numericos com casa decimal',...
            'separada por ponto (.)')
            disp('Qual será o valor inferior da saturação? ')
            disp('(use - para representar valores negativos)')
            satm = input('- ')
            if isdigit(string(abs(1000*satm)))
                temp2 = 0;
            end
        end
        res = 0;
    elseif (temp == 'N')
        res = 0;
    end
end


// Change the final time value
scs_m.props.context = ["K" "tau" "Wn" "zeta" "a" "b" "c" "T" "Kd"...
"Kp" "Ki" "Vi" "Vf" "satp" "satm" "rA=0" "rB=0" "Tf=30"];
xcos_simulate(scs_m, 4);
figure(1)
plot(U.time,U.values,'b',Y.time,Y.values,'k')
clc
