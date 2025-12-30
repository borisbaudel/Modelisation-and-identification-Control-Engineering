% *************************************************************
% *************************************************************
% ***                                                       ***
% ***        Representations Analytiques - TD 1             ***
% ***   Exercice 2 : comandabilite et observabilite         ***
% ***                                                       ***
% *************************************************************
% *************************************************************
%
% Stephane FONT - Guillaume SANDOU - 2024-2025
%


if (~exist('PetitM')),
    msgbox('Vous devez definir "m"','Erreur','Error');
    return
end
if (~exist('X0')),
    msgbox('Vous devez definir le type d''etat initial X0','Erreur','Error');
    return
end

% Declaration des donnees
long = 1;
GrosseM = 1;
%PetitM = 0.001;
g = 9.81;
long_un = GrosseM*long/(PetitM+GrosseM);
long_deux = PetitM*long/(PetitM+GrosseM);
alp = 1/long_un;
bet = long_deux/long_un;

% Declaration de la representation d'etat 
A = [0 1 0 0; g/long_un 0 0 0; 0 0 0 1; g*long_deux/long_un 0 0 0];
B = [0; 1/long_un; 0; 1+long_deux/long_un];
C = [0 0 1 0];
D = [0];

% Calcul de la commande
sys = ss(A, B, C, D);

% Calcul d'un retour d'etat
omega = sqrt(g/long_un);
ksi = sqrt(2)/2;

p1 = -ksi*omega+j*omega*sqrt(1-ksi*ksi);
p2 = -ksi*omega-j*omega*sqrt(1-ksi*ksi);
p3 = 1.5*p1;
p4 = 1.5*p2;

K = place(A, B, [p1 p2 p3 p4]) ; % K est le retour d'etat

GainCommande=-inv(C*inv(A-B*K)*B);

% Calcul d'un observateur
% Definition des poles de l'observateur

% pour information : Méthode 1
% The "place" command cannot place poles with multiplicity greater than rank(B).
% ==> lègère perturbation pour éviter le problème :
perturb=0.0001;
Kobs2 = place(A', C', [-10*abs(p1); -10*abs(p1)*(1+perturb); -10*abs(p3); -10*abs(p3)*(1+perturb)])';

% Méthode 2, programmer le calcul exact spécifique au cas étudié
p_obs = [-10*abs(p1); -10*abs(p1); -10*abs(p3); -10*abs(p3)];
det_obs = conv(conv(conv([1 -p_obs(1)], [1 -p_obs(2)]),[1 -p_obs(3)]),[1 -p_obs(4)]);
Mobs = [0 0 1 0; 0 0 0 1; bet*g 0 -alp*g 0; 0 bet*g 0 -alp*g];
Nobs = [det_obs(2); det_obs(3)+alp*g; det_obs(4); det_obs(5)];
Kobs = Mobs\Nobs ; % Kobs est la matrice de gains de l'observateur

% Pour info : (Kobs-Kobs2)./((Kobs+Kobs2)/2) % erreur relative entre les méthodes en 10^-3

% Mise en forme pour simulink
Asys = A;
Bsys = B;
Csys = eye(4);
Dsys = zeros(4,1);

Aobsv = A-Kobs(:)*C;
Bobsv = [Kobs(:) B];
Cobsv = eye(4);
Dobsv = zeros(4,2);

Kmod = K(:);
Kmod = Kmod';

message = ['________________________________________________________________________\n'];
message = [message '|  PARAMETRES DE SIMULATION\n'];
message = [message '|  m =' num2str(PetitM) '\n'];
if all(X0 == 0), 
   message = [message '|  etat intial adapte, X0 = [' num2str(X0) ']\n'];
else
   message = [message '|  etat intial non adapte, X0 = [' num2str(X0) ']\n'];
end

message = [message '|  Les gains du retour d''etat sont [' num2str(round(K)) ']\n'];
message = [message '|  Les gains de l''observateur sont [' num2str(round(Kobs')) ']\n'];
message = [message '________________________________________________________________________\n'];

% msgbox(message, 'Informations', 'help')
disp(sprintf(message))

% msgbox(message, 'Informations', 'help')

sim('Q_2_2_TEST_COMMANDE')



