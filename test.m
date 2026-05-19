clear all;
close all;
clc;


% Define grid for electric field visualization
[x, y, z] = meshgrid(-5: 0.5: 5, -5: 0.5: 5, -5: 0.5: 5);

% Electric field vector components
Ex = x;
Ey = y;
Ez = -z;

% % Permittivity tensor

% % epsilon

xx = -5 :0.5: 5;
yx = 5 :-0.5: -5;
zx = -5 :0.5: 5;

xy = 5 :-0.5: -5;
yy = -5 :0.5: 5;
zy = 5 :-0.5: -5;

xz = -5 :0.5: 5;
yz = 5 :-0.5: -5;
zz = -5 :0.5: 5;

epsilon = [
    xx yx zx;
    xy yy zy;
    xz yz zz
];

% Calculate electric displacement vector D
Dx = epsilon(1,1)*Ex + epsilon(1,2)*Ey + epsilon(1,3)*Ez;
Dy = epsilon(2,1)*Ex + epsilon(2,2)*Ey + epsilon(2,3)*Ez;
Dz = epsilon(3,1)*Ex + epsilon(3,2)*Ey + epsilon(3,3)*Ez;

% Normalize electric field vector
E_mag = sqrt(Ex.^2 + Ey.^2 + Ez.^2);
Ex = Ex ./ E_mag;
Ey = Ey ./ E_mag;
Ez = Ez ./ E_mag;

% Normalize electric displacement vector
D_mag = sqrt(Dx.^2 + Dy.^2 + Dz.^2);
Dx = Dx ./ D_mag;
Dy = Dy ./ D_mag;
Dz = Dz ./ D_mag;

% Create subplots
subplot(1,3,1);
quiver3(x, y, z, Ex, Ey, Ez, 'g', 'LineWidth', 1.5);
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Electric Field (E)');
grid on;
axis equal;

subplot(1,3,2);
quiver3(0, 0, 0, epsilon(1,1), epsilon(2,1), epsilon(3,1), 'b', 'LineWidth', 1.5);
hold on;
quiver3(0, 0, 0, epsilon(1,2), epsilon(2,2), epsilon(3,2), 'b', 'LineWidth', 1.5);
quiver3(0, 0, 0, epsilon(1,3), epsilon(2,3), epsilon(3,3), 'b', 'LineWidth', 1.5);
hold off;
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Permittivity (\epsilon)');
grid on;
axis equal;

subplot(1,3,3);
quiver3(x, y, z, Dx, Dy, Dz, 'r', 'LineWidth', 1.5);
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Electric Displacement (D)');
grid on;
axis equal;

% Adjust figure properties
fig = gcf;
fig.Position(3:4) = [1200, 400]; % Adjust figure size

% Show plot
