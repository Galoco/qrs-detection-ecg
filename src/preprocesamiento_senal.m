load('103m.mat');
fs = 200; %Frecuencia de muestreo
N = 1000; %Cantidad de muestras
ecg_no_mean = y - mean(y); %Señal de electrocardiograma sin continua
ecg_no_mean = ecg_no_mean(1:N);
% PREPROCESAMIENTO DE LA SEÑAL
% Ejercicio 5
% help zplane!!!!
% help filter!!!
% Con filter se puede diseñar


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Ejercicios 5 y 6 - Filtros %%%%%%%%%%%%%%%%%%%%
%%%  Pasa bajos  %%%
%             ( 1 - z^(-6) ) ^ 2
%  H_{L} = ---------------------
%             ( 1 - z^(-1) ) ^ 2

a = [1, -2, 1];
b = zeros(1, 33);
b(1) = 1; b(7) = -2; b(13) = 1;

figure();
zplane(b, a);
title('Diagrama de polos y ceros filtro pasabajos H_{L}');
set(gca, 'FontSize', 20)
[HL, freq_L] = freqz(b, a, N, "whole");
figure();
eje_w = linspace(0,fs,length(freq_L));
set(gca, 'FontSize', 20)
subplot(1,2,1);
set(gca, 'FontSize', 20)
plot(eje_w, abs(HL));
set(gca, 'FontSize', 20)
xlabel('\omega - [Hz]');
set(gca, 'FontSize', 20)
ylabel('|H_{L}(j\omega)|');
set(gca, 'FontSize', 20)
grid("minor");
set(gca, 'FontSize', 20)
title('Amplitud de la respuesta en frecuencia del filtro H_{L}');
set(gca, 'FontSize', 20)
subplot(1,2,2);
plot(eje_w, angle(HL));
set(gca, 'FontSize', 20)
xlabel('\omega - [Hz]');
set(gca, 'FontSize', 20)
ylabel('arg[H_{L}(j\omega)]');
set(gca, 'FontSize', 20)
grid("minor");
set(gca, 'FontSize', 20)
title('Fase de la respuesta en frecuencia del filtro H_{L}');
set(gca, 'FontSize', 20)
%figure();
%[rta_imp_1,t] = impz(b,a, 50);  % Respuesta al impulso del filtro pasabajos.
%stem(t,rta_imp_1);

%ecg_1 = filter(b, a, ecg_no_mean); % Señal de electrocardiograma a salida de filtro HL


%%%  Pasa altos  %%%
%                -1/32 + z^(-16) - z^(-17) + (1/32) * z^(-32) 
%  H_{H} = ------------------------------------------------
%                               1 - z^(-1)

c = [1, -1];
d = zeros(1, 33);
d(1) = -1/32; d(17) = 1; d(18) = -1; d(33) = 1/32;

figure();
zplane(d, c);
title('Diagrama de polos y ceros filtro pasaaltos H_{H}');
set(gca, 'FontSize', 20)
[HH, freq_H] = freqz(d, c, N, "whole");
figure();
eje_w = linspace(0,fs,length(freq_H));
subplot(1,2,1);
set(gca, 'FontSize', 20)
plot(eje_w, abs(HH));
xlabel('\omega - [Hz]');
set(gca, 'FontSize', 20)
ylabel('|H_{H}(j\omega)|');
set(gca, 'FontSize', 20)
grid("minor");
set(gca, 'FontSize', 20)
title('Amplitud de la respuesta en frecuencia del filtro H_{H}');
set(gca, 'FontSize', 20)
subplot(1,2,2);
plot(eje_w, angle(HH));
set(gca, 'FontSize', 20)
xlabel('\omega - [Hz]');
set(gca, 'FontSize', 20)
ylabel('arg[H_{H}(j\omega)]');
set(gca, 'FontSize', 20)
grid("minor");
title('Fase de la respuesta en frecuencia del filtro H_{H}');

%figure();
%[rta_imp_2,t] = impz(d,c, 50);  % Respuesta al impulso del filtro pasabajos.
%stem(t,rta_imp_2);

%ecg_2 = filter(d, c, ecg_1); % Señal de salida de HL pasada por filtro HH

%figure();
%subplot(3,1,1);
%plot(ecg_no_mean);
%title('Señal ECG original (sin continua)');
%subplot(3,1,2);
%plot(ecg_1);
%title('Señal ECG luego de pasabajos');
%subplot(3,1,3);
%plot(ecg_2);
%title('Señal ECG luego de pasabajos + pasaaltos');

%figure();
%plot(ecg_no_mean / norm(ecg_no_mean), "b");
%hold on;
%plot(ecg_1 / norm(ecg_1), "r");
%hold on;
%plot(ecg_2 / norm(ecg_2), "g");
%title('Señales superpuestas con amplitudes normalizadas - primeras mil muestras');
%legend ({"Señal original", "Señal luego pasabajos", "Señal luego pasabanda"});

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Ejercicios 7 - Filtros %%%%%%%%%%%%%%%%%%%%

%%% DERIVACION Y CUADRADO%%%
% - Derivacion
%h = 1/200;
%e =  1/(8 * h) * [1 2 0 -2 -1];
%f = [1];
%derivada = filter(e, f, ecg_2); 
%cuadrado = derivada.^2;
%hd = (1/8)*([ 1 2 0 -2 -1 zeros(1,95)]); % respuesta al impulso del sistema Hd (h = 1)

%Hd_f = fft(hd,N);
%eje_w = linspace(-fs/2,fs/2,N);

%figure;
%subplot(1,2,1);
%plot(eje_w, abs((Hd_f)));
%grid();
%title('Respuesta en frec del sistema Derivador');
%xlabel('\omega - [Hz]');
%ylabel('|H_{D}(j\omega)|');
%subplot(1,2,2);
%plot(eje_w, arg((Hd_f)));
%grid();
%xlabel('\omega - [Hz]');
%ylabel('arg\{H_{D}(j\omega)\}');

%n = 0:999;

%figure();
%plot(n, ecg_2 / norm(ecg_2), 'b');
%hold on;
%plot(n-2, derivada /norm(derivada), 'r');
%hold off;



%figure();
%plot(eje_w,abs(fft(derivada)));
%grid();
%title('Respuesta en frec de la salida del Derivador');
%xlabel('\omega - [Hz]')
%ylabel('|V(j\omega)H_{D}(j\omega)|')


% - Integracion de la señal.
%M = 15;  % Dimension de la ventana de integracion.
%integrada = zeros(1,N);
%for i = M:N
 % integrada(i) = 1/M * (cuadrado(i) + cuadrado(i-1) + cuadrado(i-2) + cuadrado(i-3) + cuadrado(i-4) + cuadrado(i-5) + cuadrado(i-6) + cuadrado(i-7) + cuadrado(i-8) + cuadrado(i-9)
  %                      + cuadrado(i-10) + cuadrado(i-11) + cuadrado(i-12) + cuadrado(i-13) + cuadrado(i-14));
%endfor

%figure();
%subplot(4,1,1);
%plot(ecg_no_mean);
%title('Señal ECG original (sin continua)');
%subplot(4,1,2);
%plot(derivada);
%title('Señal ECG derivada');
%subplot(4,1,3);
%plot(cuadrado);
%title('Señal ECG cuadrado');
%subplot(4,1,4);
%plot(integrada);
%title('Señal ECG integrada');

%figure();
%fft_cuadrado = abs(fft(cuadrado));
%f = linspace(0, 1000, length(fft_cuadrado));
%plot(fft_cuadrado, N);
%hold on;

