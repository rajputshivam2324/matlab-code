clc
clear
close all

n  = 10;
fs = 1000;
fc = [40 85];      % Cutoff frequencies (Hz)
rp = 0.7;          % Passband ripple (dB)

wn = fc/(fs/2);    % Normalized frequencies

%% Design Filters
[bp, ap] = cheby1(n, rp, wn, 'bandpass');
[bs, as] = cheby1(n, rp, wn, 'stop');

%% Compute Frequency Responses
[Hbp, f] = freqz(bp, ap, 1024, fs);
[Hbs, ~] = freqz(bs, as, 1024, fs);

%% Plot Both in One Figure
figure;

% Band-Pass Magnitude
subplot(2,2,1)
plot(f, 20*log10(abs(Hbp)))
grid on
title('Band-Pass Magnitude')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')

% Band-Stop Magnitude
subplot(2,2,2)
plot(f, 20*log10(abs(Hbs)))
grid on
title('Band-Stop Magnitude')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')

% Band-Pass Phase
subplot(2,2,3)
plot(f, unwrap(angle(Hbp))*180/pi)
grid on
title('Band-Pass Phase')
xlabel('Frequency (Hz)')
ylabel('Phase (degrees)')

% Band-Stop Phase
subplot(2,2,4)
plot(f, unwrap(angle(Hbs))*180/pi)
grid on
title('Band-Stop Phase')
xlabel('Frequency (Hz)')
ylabel('Phase (degrees)')