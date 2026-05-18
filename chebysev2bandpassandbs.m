clc
clear
close all

n=10
fs=1000
fc=[40 85]
rs=40
wn= fc/(fs/2)
[bp,ap]= cheby2(n,rs,wn,'bandpass') %% just change high and low here for lpf and hpf


[bs,as]= cheby2(n,rs,wn,'stop')
freqz(bs,as,1024,fs)