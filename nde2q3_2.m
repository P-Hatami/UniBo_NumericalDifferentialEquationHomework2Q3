% Parameters
L = 1.0;              % Domain length
Nx = 100;             % Number of spatial points
x = linspace(0, L, Nx);
dx = x(2) - x(1);
dt = 0.005;

% Initial condition: smooth hump centered at x = 0.5
u = 1 - exp(-100 * (x - 0.5).^2);

% Estimate maximum speed for time control
u_max = max(u);
t = 0;
t_max = L / u_max;    % Time for pulse to traverse domain

% Visualization setup
figure;
axis([0 L 0 1.2]);
xlabel('x');
ylabel('u(x,t)');
title('1D Burgers'' Equation: Nonlinear Upwind Scheme');
grid on;
hold on;

% Time stepping loop
while t < t_max
    u_next = u;
    for i = 2:Nx
        u_next(i) = u(i) - dt/dx * u(i) * (u(i) - u(i-1));
    end

    % Outflow boundary condition
    u_next(1) = 0;

    % Update solution
    u = u_next;

    % Plot every 0.25 units of time
    if mod(round(t/dt), 50) == 0
        plot(x, u, 'LineWidth', 2);
        drawnow;
    end

    % Advance time
    t = t + dt;
end

legend('t = 0.25', 't = 0.5', 't = 0.75', 't = 1.0');
