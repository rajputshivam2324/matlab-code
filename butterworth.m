clc
clear
close all

%% design lpf , hpf , bpf and bsf using butter worth 
fs=1000
t=0:1/fs:1
x= sin(2*pi*50*t)+sin(2*pi*130*t)+sin(2*pi*80*t)

fc=100
[b,a]=butter(4,fc/(fs/2),'low')
lpf=filtfilt(b,a,x)


[bx,ax]=butter(4,fc/(fs/2),'high')
hpf=filtfilt(bx,ax,x)


fcb=[45 85]
[by,ay]=butter(4,fcb/(fs/2),'bandpass')
bpf=filtfilt(by,ay,x)



[bz,az]=butter(4,fcb/(fs/2),'stop')
bsf=filtfilt(bz,az,x)
plot(t,bsf)