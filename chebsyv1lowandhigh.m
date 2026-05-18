clc
clear
close all

n=10
fs=1000
fc=90
rp=0.7
wn= fc/(fs/2)
[bh,ah]= cheby1(n,rp,wn,'high') %% just change high and low here for lpf and hpf


freqz(bh,ah,1024,fs)
[bl,al]= cheby1(n,rp,wn,'low') 

freqz(bl,al,1024,fs)