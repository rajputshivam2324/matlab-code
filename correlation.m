clc
clear
close all

x=[1 3 2 4]
h=[1 1 1 1]
y=xcorr(x,h)

n=-(length(h)-1):(length(x)-1)
stem(n,y)