clc
clear
close all

t=0:0.001:1;
A=2,f=5
x=A*sin(2*pi*f*t)
subplot(2,3,1)
plot(t,x)
title('Sinusoidal Singal')

y=A*cos(2*pi*f*t)
subplot(2,3,2)
plot(t,y)
title('Cosine Signal')

a=1
e=exp(t)
subplot(2,3,3)
plot(t,e)
title('Exponential Signal')

ut=-5:0.01:5
u=double(ut>=0)

ur=ut .*(ut>=0)

%% impulse
imp=zeros(size(ut))
[~,idx]=min(abs(ut))
imp(idx)=1/0.01

subplot(2,3,4)
plot(ut,u)
title('unit step')

subplot(2,3,5)
plot(ut, ur)
title('Ramp Signal')

subplot(2,3,6)
plot(ut,imp)
title('Unit Impulse')