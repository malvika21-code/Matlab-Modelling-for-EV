%Generate and plot the 3D magnetic field distribution produced by a square coil carrying a current of 1 Ampere, positioned at a height of 50 mm, with a side length of 200 mm and a total of 1 turn.
%in eqn sigma = n=1 to 4becos of 4 sides of square and each value of n is
%given to hx,hy,hz

clc 
clear all

%define the observation points
%task 2 put dx and dy = 10mm and check for Hz
dx=1;
dy=1;
% dx=10;
% dy=10;
x=(-150:dx:150)*10^(-3);
y=(-150:dy:150)*10^(-3);

%%define Transmitter coil parameters
IT=1;
a=100*10^(-3);   %half of side length
h=50*10^(-3);

for i=1:length(x)
    for j=1:length(y)
%%mag field equation
P1=a+y(j);
P2=P1;
P3=-a+y(j);
P4=P3;

Q1=a+x(i);
Q2=a-x(i);
Q3=-Q2;
Q4=-Q1;

r1=sqrt(Q1.^2+P1.^2+h.^2);
r2=sqrt(Q2.^2+P2.^2+h.^2);
r3=sqrt(Q3.^2+P3.^2+h.^2);
r4=sqrt(Q4.^2+P4.^2+h.^2);

Hx1=(IT/(4*pi))*(h./(r1.*(r1+P1)));
Hx2=(IT/(4*pi))*(-h./(r2.*(r2+P2)));
Hx3=(IT/(4*pi))*(h./(r3.*(r3+P3)));
Hx4=(IT/(4*pi))*(-h./(r4.*(r4+P4)));

Hx(i,j)=Hx1+Hx2+Hx3+Hx4;

Hy1=(IT/(4*pi))*(h./(r1.*(r1+Q1)));
Hy2=(IT/(4*pi))*(-h./(r2.*(r2-Q2)));
Hy3=(IT/(4*pi))*(h./(r3.*(r3+Q3)));
Hy4=(IT/(4*pi))*(-h./(r4.*(r4-Q4)));

Hy(i,j)=Hy1+Hy2+Hy3+Hy4;

Hz1=(IT/(4*pi))*((-P1./(r1.*(r1+Q1)))-(Q1./(r1.*(r1+P1))));
Hz2=(IT/(4*pi))*((P2./(r2.*(r2-Q2)))-(Q2./(r2.*(r2+P2))));
Hz3=(IT/(4*pi))*((-P3./(r3.*(r3+Q3)))-(Q3./(r3.*(r3+P3))));
Hz4=(IT/(4*pi))*((P4./(r4.*(r4-Q4)))-(Q4./(r4.*(r4+P4))));

Hz(i,j)=Hz1+Hz2+Hz3+Hz4;

    end
end

[X,Y]=meshgrid(x,y)

% figure(1)
% surf(X,Y,Hx)
% 
% figure(2)
% surf(X,Y,Hy)

figure(3)
surf(X,Y,Hz)

figure(4)
plot(x,Hz(:,151))















