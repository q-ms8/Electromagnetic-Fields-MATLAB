clear all;
close all;
clc;

% Define electric field magnitude
E_magnitude = 1;

% Define grid points
[x, ~, z] = meshgrid(-2:0.1:2, -2:0.1:2, -2:0.1:2);

% Define permittivity for different scenarios
epsilon_linear = 2; % Linear and isotropic
epsilon_homogeneous = 1 + 0.5*sin(x) + 0.5*sin(z); % Homogeneous and isotropic
epsilon_nonhomogeneous = 1 + 0.2*sin(x) + 0.2*sin(z); % Non-homogeneous and isotropic
epsilon_anisotropic = repmat([1, 0.5, 0.2], [size(x,1), size(x,2), size(x,3), 1]); % Isotropic but anisotropic

% Calculate electric displacement for different scenarios
D_linear = epsilon_linear * E_magnitude;
D_homogeneous = epsilon_homogeneous .* E_magnitude;
D_nonhomogeneous = epsilon_nonhomogeneous .* E_magnitude;
D_anisotropic = repmat(epsilon_anisotropic(:,:,1), [1, 1, 1, 3]) .* E_magnitude;

% Define constants
epsilon_0 = 8.854e-12;  % Vacuum permittivity (F/m)
epsilon_r_iso = 2;      % Relative permittivity of isotropic dielectric
epsilon_r_homo = 5;     % Relative permittivity of homogeneous dielectric

% Define grid for electric field
[X, Y, Z] = meshgrid(linspace(-1, 1, 10), linspace(-1, 1, 10), linspace(-1, 1, 10));
Ex = ones(size(X));  % Electric field in x-direction
Ey = ones(size(Y));  % Electric field in y-direction
Ez = ones(size(Z));  % Electric field in z-direction

% Calculate electric displacement (D) for isotropic dielectric
D_iso_x = epsilon_0 * epsilon_r_iso * Ex;
D_iso_y = epsilon_0 * epsilon_r_iso * Ey;
D_iso_z = epsilon_0 * epsilon_r_iso * Ez;

% Calculate electric displacement (D) for homogeneous dielectric
D_homo_x = epsilon_0 * epsilon_r_homo * Ex;
D_homo_y = epsilon_0 * epsilon_r_homo * Ey;
D_homo_z = epsilon_0 * epsilon_r_homo * Ez;

% Plot quiver plot for Electric Field and Electric Displacement
figure;
quiver3(X, Y, Z, Ex, Ey, Ez, 'b'); hold on;
quiver3(X, Y, Z, D_iso_x, D_iso_y, D_iso_z, 'r'); hold on;
quiver3(X, Y, Z, D_homo_x, D_homo_y, D_homo_z, 'g'); hold off;
xlabel('x');
ylabel('y');
zlabel('z');
title('Electric Field and Electric Displacement');
legend('Electric Field', 'Isotropic Dielectric', 'Homogeneous Dielectric');

% Plot the relation between electric displacement and electric field for each scenario
% Linear and isotropic
figure;
quiver(x(:,:,1), z(:,:,1), E_magnitude * ones(size(x(:,:,1))), zeros(size(x(:,:,1))), 'color', 'r');
xlabel('X-axis');
ylabel('Z-axis');
title('Linear and Isotropic');

% Homogeneous and isotropic
figure;
quiver3(x, z, zeros(size(x)), zeros(size(x)), zeros(size(x)), D_homogeneous, 'color', 'g');
view(30, 30);  % Adjust viewing angle as needed
xlabel('X-axis');
ylabel('Z-axis');
zlabel('Electric Displacement (D)');
title('Homogeneous and Isotropic');

% Non-homogeneous and isotropic
figure;
quiver3(x, z, zeros(size(x)), zeros(size(x)), zeros(size(x)), D_nonhomogeneous, 'color', 'b', 'AutoScale', 'off');
view(30, 30);  % Adjust viewing angle as needed
xlabel('X-axis');
ylabel('Z-axis');
zlabel('Electric Displacement (D)');
title('Non-homogeneous and Isotropic');
