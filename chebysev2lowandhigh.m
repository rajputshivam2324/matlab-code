clc
clear
close all

n=10
fs=1000
fc=90
rp=40
wn= fc/(fs/2)
[bh,ah]= cheby2(n,rp,wn,'high') %% just change high and low here for lpf and hpf



[bl,al]= cheby2(n,rp,wn,'low') 

freqz(bl,al,1024,fs)
