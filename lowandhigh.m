clc
clear
close all

n=10
fs=1000
fc=90
a=1
wn= fc/(fs/2)
[bh]= fir1(n,wn,'high',hamming(n+1)) %% just change high and low here for lpf and hpf

[bl]= fir1(n,wn,'low',hamming(n+1)) 

[lp,f]=freqz(bl,a,1024,fs)
[hp,~]=freqz(bh,a,1024,fs)

subplot(2,2,1)
plot(f,20*log10(abs(lp)))

subplot(2,2,2)
plot(f,20*log10(abs(hp)))

subplot(2,2,3)
plot(f,angle(lp)*180/pi)

subplot(2,2,4)
plot(f,angle(hp)*180/pi)
