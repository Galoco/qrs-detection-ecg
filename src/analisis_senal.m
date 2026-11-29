load('103m.mat');

% ANÁLISIS DE LA SEÑAL

%Ejercicio 1 - Sacar captura a QRS manualmente
figure();
plot(y);
set(gca, 'FontSize', 16)
xlim([0 361112]);
ylim([-5.750 2.05e+03]);
grid on;
title('Señal de ECG', "fontsize", 20);
xlabel('Muestras [n]', "fontsize", 20);
ylabel('Señal S[n]', "fontsize", 20);
%Edit -> Axis Propierties -> Clic en la señal -> Line: no line, Marker:
%elegir uno

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ejercicio 2 - QRS y su FFT:
% QRS 1
%figure();
%qrs = y(140:158);
%qrs_no_mean = qrs - mean(qrs)
%stem(qrs_no_mean);
%grid on;
%title('Primer QRS');
%xlabel('Hz');
%ylabel('Señal S[n]');

% FFT
%figure();
%plot(abs(fft(qrs_no_mean, 1000)));
%grid on;
%title('Transformada de completa sin continua', "fontsize", 16);
%xlabel('Frecuencia [Hz]', "fontsize", 16);
%ylabel('FFT', "fontsize", 16);


% QRS 2 
figure();
qrs2 = y(130:170);

set(gca, 'FontSize', 16)
qrs_no_mean2 = qrs2 - mean(qrs2)
stem(qrs_no_mean2);
set(gca, 'FontSize', 16)
grid on;
title('Primer QRS',"fontsize", 20);
xlabel('Muestras [n]',"fontsize", 20);
ylabel('Señal S[n]',"fontsize", 20);

% FFT
figure();
plot(abs(fft(qrs_no_mean2,1000 )));
set(gca, 'FontSize', 16)
grid on;
title('Transformada completa sin continua',"fontsize", 20);
xlabel('[hz]',"fontsize", 20);
ylabel('FFT',"fontsize", 20);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ejercicio 3 - Espectrograma
% Agarro 11 latidos

figure();
plot(y);
funcion = y(140:2120);
figure();
subplot(2,1,1);

plot(funcion - mean(funcion));
set(gca, 'FontSize', 20)
grid on;
%title('Primer QRS',"fontsize", 20);
xlabel('Muestras[n]',"fontsize", 20);
ylabel('Señal S[n]',"fontsize", 20);
subplot(2,1,2);
specgram(funcion - mean(funcion), 1024, 200, hamming(30), 29);
%specgram(funcion - mean(funcion), 1024, 200, hamming(200), 199);
% Ejercicio 4 - Ruidos de 60 Hz en espectrograma y ruido del aparato en tiempo


