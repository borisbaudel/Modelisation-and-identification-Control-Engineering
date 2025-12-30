% *************************************************************
% ***                                                       ***
% ***        Representations Analytiques - TD 1             ***
% ***      Exercice 1 : Representation du systeme           ***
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
PetitM = 1;
g = 9.81;
long_un = GrosseM*long/(PetitM+GrosseM);
long_deux = PetitM*long/(PetitM+GrosseM);

%%
% *************************************************************
% *** 1.1 Representation sous forme d'etat
% *************************************************************

% Declaration de la representation d'etat 
A = [0 1 0 0;
     g/long_un 0 0 0;
     0 0 0 1;
     g*long_deux/long_un 0 0 0];
 
B = [0; 1/long_un; 0; 1+long_deux/long_un];

C = [1 0 0 0; 0 0 1 0];                                     % La matrice C

D = [0; 0];

%% Definition du systeme sous forme etat
sys_etat = ss(A,B,C,D);                               %% Representation d'etat avec la fonction ss
fieldnames(sys_etat)
RecupererA = sys_etat.A;                              %% Recuperer la matrice A
RecupererB = sys_etat.B;                           %% B
RecupererC = sys_etat.C;                             %% C
RecupererD = sys_etat.D ;                         %% D

%% ************************************************************
% *** 1.2 Representation sous forme de transfert
% *************************************************************

sys_tf = tf(sys_etat);                                   %% Passe du formalisme d'etat a la fonction de Transfert
fieldnames(sys_tf)
RecupererNum11 = sys_tf.Numerator{1,1};                  %% Attention une entrée et deux sortie
RecupererNum21 = sys_tf.Numerator{2,1}                           %% 
RecupererDen11 = sys_tf.Denominator{1,1}                           %% 
RecupererDen21 = sys_tf.Denominator{2,1}                          %% 

%% *************************************************************
% *** 1.3 Representation sous forme zero(s)-pole(s)-gain(s)
% *************************************************************

sys_zeropolegain = zpk(sys_etat)                         %% 
fieldnames(sys_zeropolegain)
RecupererGain = sys_zeropolegain.K
%
% Zeros par voie
RecupererZeros11 = sys_zeropolegain.Z{1,1};  % zéros de la voie sortie1 <- entrée1
RecupererZeros21 = sys_zeropolegain.Z{2,1};  % zéros de la voie sortie2 <- entrée1

% Pôles par voie (utiliser .P, pas .Z)
RecupererPoles11 = sys_zeropolegain.P{1,1};
RecupererPoles21 = sys_zeropolegain.P{2,1};

%% Stabilite ?

pole(sys_etat)                                      %%
pzmap(sys_etat)                                     %% 
sgrid
axis equal

