%% Homework Solution
% Question 3 


%% CLEARING
clear all;
close all;
clc;


%% The example 
[x,y]=meshgrid(-3*pi/2:0.5:3*pi/2); 
X=-cos(x); 
Y=sin(y); 
figure
quiver(x,y,X,Y)
xlabel('X');
ylabel('Y');
title('The Example Vector ');
grid on;

div=divergence(x,y,X,Y); 
figure
surf(x,y,div); 
xlabel('X');
ylabel('Y');
title('The Divergance of Example Vector ');
grid on;


cue = curl(x, y, X, Y);
figure
surf(x,y,cue); 
xlabel('X');
ylabel('Y');
title('The Curl of Example Vector ');
grid on;


%% The first vector A1


[x,y]=meshgrid(-3*pi/2:0.5:3*pi/2); 
X1=sin(4*y); 
Y1=2*cos(3*x); 

figure
subplot(2, 2, 1:2)
quiver(x,y,X1,Y1)
xlabel('X');
ylabel('Y');
title('The First Vector ( A1 = sin(4y)ax + 2cos(3x)ay )');
grid on;


%% The divergance of the first vector 
subplot(2, 2, 3)
div1=divergence(x,y,X1,Y1); 
surf(x,y,div1); 
xlabel('X');
ylabel('Y');
zlabel('Z');
title('The Divergance of The Vector');
grid on;
axis equal;


%% The curl of the first vector 
subplot(2, 2, 4)
cu1= curl(x,y,X1,Y1);
surf(x,y,cu1); 
xlabel('X');
ylabel('Y');
zlabel('Z');
title('The Curl Of the Vector');
grid on;
axis equal;


%% The Second vector A2


[x,y]=meshgrid(-3*pi/2:0.5:3*pi/2); 
X2 = -x^2; 
Y2 = x*y; 

figure
subplot(2, 2, 1:2)

quiver(x,y,X2,Y2)
xlabel('X');
ylabel('Y');
title('The Second Vector (A2 = -x^2 ax + xy ay)');
grid on;

%% The divergance of the second vector 
subplot(2, 2, 3)
div2=divergence(x,y,X2,Y2); 
surf(x,y,div2); 
xlabel('X');
ylabel('Y');
zlabel('Z');
title('The Divergance of The Vector');
grid on;
axis equal;


%% The curl of the second vector 
subplot(2, 2, 4)
cu = curl(x,y,X2,Y2);
surf(x,y,cu); 
xlabel('X');
ylabel('Y');
zlabel('Z');
title('The Curl Of the Vector');
grid on;
axis equal;



