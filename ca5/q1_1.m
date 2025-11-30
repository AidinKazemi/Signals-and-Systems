tstart=-1;
tend=1;
fs=50;
ts=1/fs;
T=(tend-tstart);
N=T/ts;
t=tstart:ts:tend-ts;
f=(-fs/2):(fs/N):(fs/2-fs/N);

x1=cos(10*pi*t);
y1=fftshift(fft(x1));
out=y1/max(abs(y1));

figure;
plot(t,x1);
title('cos(10\pit)');
xlabel('time')
ylabel('amplitude')
figure;
plot(f,abs(out));
title('Fourier');
xlabel('f')
ylabel('amplitude')