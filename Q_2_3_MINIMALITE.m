% *************************************************************
% *************************************************************
% ***                                                       ***
% ***        Representations Analytiques - TD 1             ***
% ***   Exercice 2 : comandabilite et observabilite         ***
% ***                                                       ***
% *************************************************************
% *************************************************************
%
% Stephane FONT - Guillaume SANDOU
%

clear all
close all

% Declaration des donnees
long = 1;
GrosseM = 1;
PetitM = ???? ; % 1 ou 0.001                            %% ????
g = 9.81;
long_un = GrosseM*long/(PetitM+GrosseM);
long_deux = PetitM*long/(PetitM+GrosseM);
alp = 1/long_un;
bet = long_deux/long_un;

A = [0 1 0 0; g/long_un 0 0 0; 0 0 0 1; g*long_deux/long_un 0 0 0];
B = [0; 1/long_un; 0; 1+long_deux/long_un];
C = [0 0 1 0];
D = [0];

sys = ss(A, B, C, D);

%% *************************************************************
%  *** 2.3.a Analyse de la matrice de commandabilite
%  *************************************************************

% Calcul de la matrice de commandabilite
Matrice_commanbdabilite  = ctrb(sys)

% Trace des valeurs singulieres
svd(Matrice_commanbdabilite)
petite_valeur=1e-15;
figuren SVD_COMMANDABILITE
bar(log10(svd(Matrice_commanbdabilite)+petite_valeur));
title('SVD Commandabilite')
figuren

%% *************************************************************
%  *** 2.3.b Analyse de la matrice d'observabilite
%  *************************************************************

% Calcul de la matrice d'observabilite
Matrice_observabilite  = ????                           %% ????

% Trace des valeurs singulieres
svd(Matrice_observabilite)
petite_valeur=1e-15;
figuren SVD_OBSERVABILITE
bar(????);                                              %% ????
title('SVD Observabilite')
figuren

%% *************************************************************
%  *** 2.3.c Analyse du transfert
%  *************************************************************

% Visualisation du transfert
sys_transfert = ????                                 %% ????

% *************************************************************
% *** 2.3.d Test Popov-Belevitch-Hautus
% *************************************************************

vect = eig(A);

for i = 1:length(A)
    figuren(['MODE_' num2str(i) '    | valeur_propre=' num2str(vect(i))])
    
    mode = ???? ;                                       %% ????
    Rpole = mode*eye(4)-A;
    Rc = ???? ;                                         %% ????
    Ro = ???? ;                                         %% ????
    
    subplot(1,2,1);
    bar(log10(svd(Rc)+1e-10)); title('SVD Rc');
    
    subplot(1,2,2);
    bar(log10(svd(Ro)+1e-10)); title('SVD Ro');
    figuren
end
