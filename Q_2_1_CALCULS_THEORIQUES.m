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

% *************************************************************
% *** 2.1 Etude formelle du systeme
% *************************************************************

% Declaration de la representation d'etat 
A = '[0,1,0,0; g/long_un,0,0,0 ; 0,0,0,1 ; g*long_deux/long_un,0,0,0]';
 
B = '[0; 1/long_un; 0; 1+long_deux/long_un]';
 
C = '[1 0 0 0; 0 0 1 0]';                                                      %% 
 
D = '[0]';

% Definition des elements symboliques
A = str2sym(A); 
B = str2sym(B); 
C = str2sym(C); 
D = str2sym(D);

%% Valeurs propres du systeme en BO
vp = eig(A)


% Matrices de commandabilité / observabilité
Matrice_commandabilite_formelle = [B, A*B, A^2*B, A^3*B];   % 4x4 (carrée)
Matrice_observabilite_formelle = [C; C*A; C*A^2; C*A^3];    % 8x4 (non carrée)

%% Calcul du determinant
det_comm = det(Matrice_commandabilite_formelle)
det_obsv = det(Matrice_observabilite_formelle)