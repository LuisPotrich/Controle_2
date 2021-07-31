clear
xdel(winsid())
clc()
num_select = 0;
escolha = 0;
K=1; Wn=2; zeta=0.7; Vi=0; Vf=1; 
Kc=1; a=1; T1=1; T2=1;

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
        filename= "C:\Users\dudup\Documents\GitHub\controle2\Trabalho_Pratico_3\Atividade 2\Figura_2_1AA.zcos";
    case 2 then
        num_select = 1;
        filename= "C:\Users\dudup\Documents\GitHub\controle2\Trabalho_Pratico_3\Atividade 2\Figura_2_1.zcos";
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
pton = 0;

figure(1)
set(gca(),"auto_clear","off")

while (continuacao == 1)
    if (escolha == 1)
        while (res == 1)
            clc
            disp('Use apenas valore numericos com casa decimal',...
                'separada por ponto (.)')
            disp('Use valores negativos')
            disp('Qual será o valor de a?')
            a  = input('- ')
            disp('Qual será o valor de T1?')
            T1 = input('- ')
            disp('Qual será o valor de T2?')
            T2 = input('- ')
            if isnum(string(a))
                if isnum(string(T1))
                    if isnum(string(T2))
                        res = 0;
                    end
                end
            end
            if (res == 1)
                clc
            disp('Use apenas valore numericos com casa decimal',...
                'separada por ponto (.)')
                disp(' ')
            end
        end
    elseif (escolha == 2)
        while (res == 1)
            clc
            disp('Use apenas valore numericos com casa decimal',...
                'separada por ponto (.)')
            disp('Use valores negativos')
            disp('Qual será o valor de a?')
            a  = input('- ')
            disp('Qual será o valor de T?')
            T1 = input('- ')
            if isnum(string(a))
                if isnum(string(T1))
                    res = 0;
                end
            end
            if (res == 1)
                clc
            disp('Use apenas valore numericos com casa decimal',...
                'separada por ponto (.)')
                disp(' ')
            end
        end
    else
        res = 0;
    end


    // Change the final time value
    scs.props.context = ["K" "Wn" "zeta" "a" "T1" "T2"...
        "Kc" "Vi" "Vf" "Tf=15"];
    xcos_simulate(scs, 4);
    
    if (pton == 0)
        plot(U.time,U.values,'k')
        pton = 1;
    end
    
    plot(Y.time,Y.values,'b')
    clc
    clear U Y
    
    disp('Deseja colocar mais valores para z1 e p1?')
    disp('1´para sim')
    disp('2 para não')
    continuacao = input('- ')
    if (continuacao == 1)
        res = 1;
    end
end
