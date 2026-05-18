clc
clear
close all

n=10
fs=1000
fc=[45 85]
wn= fc/(fs/2)
bp= fir1(n,wn,'bandpass',hamming(n+1)) %% just change high and low here for lpf and hpf
a=1

freqz(bp,a,1024,fs)
bs= fir1(n,wn,'stop',hamming(n+1)) 

freqz(bp,a,1024,fs)