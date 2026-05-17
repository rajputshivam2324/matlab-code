clc
clear
close all

x=[1 3 2 4]
h=[1 1 1 1]
y=conv(x,h)

n=0:length(y)-1
stem(n,y)