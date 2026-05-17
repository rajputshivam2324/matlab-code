clc
clear
close all

t=0:0.01:1
Am=1 , fm=5
m= Am*sin(2*pi*fm*t)
subplot(2,3,1)
plot(t,m)
title('message signal')

Ac=2 , fc=25
c= Ac*cos(2*pi*fc*t)
subplot(2,3,2)
plot(t,c)
title('carrier signal')


s=(1+1*m) .*c
subplot(2,3,3)
plot(t,s)
title('modulated signal')