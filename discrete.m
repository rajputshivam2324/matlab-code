clc
clear
close all

n=-5:5
u=n>=0

subplot(2,2,1)
stem(n,u)
title('Unit Step')

ui=n==0
subplot(2,2,2)
stem(n,ui)
title('Unit Impulse')

ur= n .*(n>=0)
subplot(2,2,3)
stem(n,ur)
title('Unit Ramp')
