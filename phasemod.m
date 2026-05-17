clc
clear
close all

t=0:0.01:1
Am=1
fm=5
m= Am*sin(2*pi*fm*t)

Ac=2
fc=25
kp=1
s=Ac*cos(2*pi*fc*t+ kp*m)
plot(t,s)