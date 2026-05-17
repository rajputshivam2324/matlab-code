    clc
    clear
    close all
    
    n=10
    N=0:n-1
    x=[1 2 3 4 5]

    dft=fft(x,n)
    
   
    subplot(2,1,1)
    stem(N,dft)
    title('DFT')

    idft= ifft(dft,n)
    subplot(2,1,2)
    stem(N,idft)
    title('IDFT')
