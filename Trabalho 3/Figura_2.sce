clear
xdel(winsid())
clc()
num_select = 0;
escolha = 0;
K=1; Wn=2; zeta=0.7; Vi=0; Vf=1; 
Kc=1; z1=1; z2=1; p1=1; p2=1;
while num_select == 0
    disp('Qual o sistema que será utilizado?')
    disp('1 Para Avanço e Atraso')
    disp('2 Para Atraso')
    disp('3 Para Avanço')
    escolha = input('- ')
    if (escolha == 3)
        escolha = 2;
    end
    switch escolha
    case 1 then
        num_select = 1;
        filename= "Figura_2_1AA.zcos";
    case 2 then
        num_select = 1;
        filename= "Figura_2_1.zcos";
    end
end

scs = xcosDiagramToScilab(filename),

clear num_select
clc
res = 0;
disp('Use apenas valore numericos com casa decimal separada',...
'por ponto (.)')

while (res == 0)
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
    if (res == 0)
        clc
        disp('Por favor, use apenas valore numericos com casa',...
        'decimal separada por ponto (.)')
        disp(' ')
    end
end

continuacao = 1;
keepr = 0;

figure(1)
set(gca(),"auto_clear","off")

while (continuacao == 1)
    if (escolha == 1)
        while (res == 1)
            clc
            disp('Use apenas valore numericos com casa decimal separada',...
            'por ponto (.)')
            disp('Qual será o ganho do compensador?')
            Kc = input('- ')
            disp('Qual será o valor de z1?')
            disp('Use numeros negativos')
            z1 = input('- ')
            disp('Qual será o valor de p1?')
            disp('Use numeros negativos')
            p1 = input('- ')
            disp('Qual será o valor de z2?')
            disp('Use numeros negativos')
            z2 = input('- ')
            disp('Qual será o valor de p2?')
            disp('Use numeros negativos')
            p2 = input('- ')
            if isnum(string(z1))
                if isnum(string(p1))
                    if isnum(string(z2))
                        if isnum(string(p2))
                            if isnum(string(Kc))
                                res = 0;
                            end
                        end
                    end
                end
            end
            if (res == 1)
                clc
                disp('Por favor, use apenas valore numericos com casa',...
                'decimal separada por ponto (.)')
                disp(' ')
            end
        end
    elseif (escolha == 2)
        while (res == 1)
            clc
            disp('Use apenas valore numericos com casa decimal separada',...
            'por ponto (.)')
            disp('Qual será o ganho do compensador?')
            Kc = input('- ')
            disp('Qual será o valor de z1?')
            disp('Use numeros negativos')
            z1 = input('- ')
            disp('Qual será o valor de p1?')
            disp('Use numeros negativos')
            p1 = input('- ')
            if isnum(string(z1))
                if isnum(string(p1))
                    if isnum(string(Kc))
                        res = 0;
                    end
                end
            end
            if (res == 1)
                clc
                disp('Por favor, use apenas valore numericos com casa',...
                'decimal separada por ponto (.)')
                disp(' ')
            end
        end
    else
        res = 0;
    end


    // Change the final time value
    scs.props.context = ["K" "Wn" "zeta" "z1" "z2" "p1" "p2"...
        "Kc" "Vi" "Vf" "Tf=30"];
    xcos_simulate(scs, 4);
    if (keepr == 0)
        plot(R.time,R.values,'k')
        keepr = 1;
    end
    plot(Y.time,Y.values,'b')
 
    clc
    clear U Y
    
    disp('Deseja colocar mais valores para z1 e p1?')
    disp('1´para sim')
    disp('2 para não')
    continuacao = input('- ')
    res = 1;
    
end
