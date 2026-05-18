clc
clear
close all

n=9
rp=40

[b,a]=cheby2(n,rp,[45 80],'bandpass','s')
w=linspace(0,1000,1000)
[h,w]=freqs(b,a,w)

subplot(2,2,1)
plot(w,abs(h))
subplot(2,2,3)
plot(w, angle(h))

[bh,ah]=cheby2(n,rp,[45 80],'stop','s')
[h,w]=freqs(bh,ah,w)
subplot(2,2,2)
plot(w,abs(h))
subplot(2,2,4)
plot(w, angle(h))


