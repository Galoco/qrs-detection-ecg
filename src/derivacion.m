load('103m.mat');
fs = 200; %Frecuencia de muestreo
N = 1000; %Cantidad de muestras
ecg_no_mean = y - mean(y); %Señal de electrocardiograma sin continua

%%% DERIVACION %%%
% - Derivacion
hd = (1/8)*([ 1 2 0 -2 -1 zeros(1,95)]); % respuesta al impulso del sistema Hd (h = 1)

Hd_f = fft(hd,N);
eje_w = linspace(-fs/2,fs/2,N);

figure;
subplot(1,2,1);
plot(eje_w, abs(fftshift(Hd_f)));
grid();
title('Respuesta en frec del sistema Derivador');
xlabel('\omega - [Hz]');
ylabel('|H_{D}(j\omega)|');
subplot(1,2,2);
plot(eje_w, arg(fftshift(Hd_f)));
grid();
xlabel('\omega - [Hz]');
ylabel('arg\{H_{D}(j\omega)\}');


figure;
stem(hd);
axis([0, 20, -0.3, 0.3]);
grid();
title('Respuesta en el tiempo al impulso del sistema derivador.');
xlabel('n - [muestras]');
ylabel('h_{D}[n]');



dvdt_f = Hd_f .* fft(v_N(1, 1:N),N); % Producto de la transferencia de entrada y del sistema
dvdt = ifft(dvdt_f,N);               % repuesta del sistema derivador a la entrada v[n].

figure();
plot(eje_w,abs(fftshift(dvdt_f)));
grid();
title('Respuesta en frec de la salida del Derivador');
xlabel('\omega - [Hz]')
ylabel('|V(j\omega)H_{D}(j\omega)|')


figure(); 
eje_t = linspace(0,t_periodo,N);
plot(eje_t, dvdt);
grid();
title('resp en t de salida del h_{D}');
xlabel('t - [seg]');
ylabel('v(t)');
