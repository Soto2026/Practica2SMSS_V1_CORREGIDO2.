
% Limpia la ventana de comandos, elimina variables del workspace y cierra todas las
%  figuras abiertas.

clc; clear; close all;

tspan = [0 10];% Define el intervalo de tiempo de simulación desde 0 hasta 10 segundos.

% Establece las condiciones iniciales del sistema: posición y velocidad del carro en cero,
% ángulo inicial del péndulo de 0.1 grados convertido a radianes, y velocidad angular 
% inicial 0.
x0 = [0; 0; deg2rad(0.1); 0];

% Resuelve numéricamente el sistema de ecuaciones diferenciales usando el método ODE45,
% empleando la función dinámica definida en el archivo "Practica2SMSS_V1".
[t,x] = ode45(@Practica2SMSS_V1, tspan, x0);


% Crea una nueva ventana de figura para la visualización de resultados.
figure

% Grafica la evolución temporal de todas las variables de estado del sistema.
plot(t,x)

% Asigna una leyenda a cada señal, utilizando notación del problema.
legend('x_c','x_c punto','\alpha','\alpha punto')

% Activa la cuadrícula para facilitar la lectura e interpretación de las gráficas.
grid on

%***********************************************************************
figure;  % Crea una nueva ventana de figura

% Subplot 1: posición del carro (x_c)
subplot(4,1,1);                % Divide la figura en 4 filas y 1 columna, activa el primer eje
plot(t, x(:,1), 'b', 'LineWidth', 1.5);  % Grafica x_c vs tiempo
ylabel('x_c [m]');             % Etiqueta del eje Y
title('Simulación del sistema masa-carro-péndulo'); % Título general
grid on;                        % Activa cuadrícula

% Subplot 2: velocidad del carro (x_c')
subplot(4,1,2);                % Activa el segundo eje
plot(t, x(:,2), 'r', 'LineWidth', 1.5);  % Grafica x_c' vs tiempo
ylabel('x_c'' [m/s]');         % Etiqueta del eje Y (comilla simple indica derivada)
grid on;

% Subplot 3: ángulo del péndulo (alpha)
subplot(4,1,3);                % Activa el tercer eje
plot(t, x(:,3), 'g', 'LineWidth', 1.5);  % Grafica alpha vs tiempo
ylabel('\alpha [rad]');        % Etiqueta del eje Y
grid on;

% Subplot 4: velocidad angular del péndulo (alpha')
subplot(4,1,4);                % Activa el cuarto eje
plot(t, x(:,4), 'm', 'LineWidth', 1.5);  % Grafica alpha' vs tiempo
xlabel('Tiempo [s]');          % Etiqueta del eje X
ylabel('\alpha'' [rad/s]');    % Etiqueta del eje Y
grid on;

%% Comentarios adicionales
% 1. Cada subplot representa un "canal" del Scope de Simulink.
% 2. El operador ':' permite extraer todas las filas de una columna específica,
%    generando vectores de tiempo correspondientes a cada estado.
% 3. LineWidth y colores son opciones de estilo para mejorar la visibilidad.
% 4. Esta metodología permite comparar simultáneamente todas las variables
%    relevantes del sistema en un formato visualmente ordenado.
%***********************************************************************

