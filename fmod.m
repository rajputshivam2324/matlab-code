clc
clear
close all

Ac=2
fm=5
fc=25
t=0:0.01:1
beta=0.5
s=Ac*cos(2*pi*fc*t+ beta*sin(2*pi*fm*t) )
plot(t,s)