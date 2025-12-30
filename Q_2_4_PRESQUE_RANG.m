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
PetitM = ???? ; % 1 ou 0.001                        %% ????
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

% *************************************************************
% *** 2.4.a Forme canonique pour l'observabilite
% *************************************************************

% Calcul de la matrice d'observabilite
Matrice_observabilite  = obsv(sys)
[u, s, v] = svd(????)                               %% ????

% Changement de base
T = ????                                            %% ????
ss2ss(sys, T)

% *************************************************************
% *** 2.4.b Calcul de rang ?
% *************************************************************

r = rank(Matrice_observabilite)

% help rank
% type rank

