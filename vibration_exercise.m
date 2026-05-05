%It is assumed that the plane is horizontal
clear
format compact
syms theta(t)
m1=10; m2=10; M=30; a=0.4; b=0.6; k=1000; kt=1;
theta0=0; theta_dot0=1;
Io = M/12*(a+b)^2+M*(b-a)^2/4;%determine the I in O point
A1=(Io+m1*a^2+m2*b^2);%coefficient of theta_doble_dot
A2=(k*a^2+k*b^2+kt);%coefficient of theta
eq = A1*diff(theta,t,2)+A2*theta==0
tdot = diff(theta,t);
eq1 = theta(0)==0;
eq2 = tdot(0) ==1;
EOM = vpa(dsolve(eq,[eq1,eq2]),5)
fprintf("the EOM of m2 position:\n");
x_m2 = b*EOM*1000
fprintf("natural frequency is:\n");
wn=sqrt(A2/A1)
fplot(x_m2,[0,3]);
xlabel('Time(t)');
ylabel('m2 position(mm)');
