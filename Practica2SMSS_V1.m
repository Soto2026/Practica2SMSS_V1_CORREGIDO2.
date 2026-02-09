

function dxdt = Practica2SMSS_V1(~,x) % Practica2SMSS_V1(t,x) El tiempo no esta explicito
                                      %  por eso t = ~
    % x(1) = x_c
    % x(2) = x_c punto
    % x(3) = alpha
    % x(4) = alpha punto
    
    % Parametros 
    Ip = 0.0079;
    Mc = 0.7031;
    Lp = 0.3302;
    Mp = 0.23;
    Fc = 0;
    Beq = 4.3;
    g = 9.81;
    Bp = 0.0024;

    A = (Ip + Mp*(Lp^2))*Fc;
    B = (Mp^2)*(Lp^2)*g;
    C = (Ip + Mp*(Lp^2))*Beq;
    D = Ip*Mp*Lp + (Mp^2)*(Lp^3);% Se corrigio signo de "-" a "+".
    E = Mp*Lp*Bp;
    F = (Mc + Mp)*Mp*g*Lp;
    G = (Mc + Mp)*Bp;
    H = Fc*Mp*Lp;
    K = (Mp^2)*(Lp^2);
    M = Beq*Mp*Lp;
    N = (Mc + Mp)*Ip + Mc*Mp*(Lp^2);
    P = (Mp^2)*(Lp^2);

    dxdt = zeros(4,1); % Inicializa el vector columna de derivadas de estado con cuatro 
                       % elementos en cero, donde cada posición almacenará la derivada 
                       % temporal de una variable de estado del sistema
    
    dxdt(1) = x(2); % x_c punto = velocidad del carro
    dxdt(2) = (A + B*cos(x(3))*sin(x(3)) - C*x(2) - D*x(4)^2*sin(x(3)) - E*x(4)*cos(x(3))) ...
               / (N + P*sin(x(3))^2);
    dxdt(3) = x(4);
    dxdt(4) = (F*sin(x(3)) - G*x(4) + H*cos(x(3)) - K*x(4)^2*sin(x(3))*cos(x(3)) - M*x(2)*cos(x(3))) ...
               / (N + P*sin(x(3))^2);
    % El mismo denominador en ambas ED significa que el sistema es acoplado.
    
end
