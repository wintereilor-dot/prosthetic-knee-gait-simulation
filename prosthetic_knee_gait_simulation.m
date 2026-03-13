%% PROSTHETIC KNEE GAIT SIMULATION
% Karla Winter Eilor- Engineering Portfolio Project 2
% This program simulates the motion of a prosthetic knee during a walking
% gait cycle using a simplified biomechanical model.
%
% The leg is modeled as two rigid segments:
% 1) Thigh
% 2) Shank (lower leg)
%
% The program:
% - generates hip, knee, and ankle joint angles
% - calculates joint positions
% - animates the walking motion
% - estimates knee torque
% - produces engineering plots used in prosthetic analysis

clc
clear
close all

%% SECTION 1: DEFINING PHYSICAL PARAMETERS

% Length of thigh (meters)
L_thigh = 0.45;

% Length of shank (meters)
L_shank = 0.45;

% Mass of thigh segment (kg)
m_thigh = 7;

% Mass of shank segment (kg)
m_shank = 4;

% Gravitational acceleration (m/s^2)
g = 9.81;

%% SECTION 2: TIME FOR ONE GAIT CYCLE

% Simulate one walking cycle lasting 1 second
t = linspace(0,1,150);

% Creates 150 evenly spaced time points


%% SECTION 3: DEFINING JOINT ANGLES
% Sinusoidal functions approximate natural walking motion

% Hip motion (degrees)
hip_angle_deg = 20 * sin(2*pi*t);

% Knee flexion (degrees)
knee_angle_deg = 40 * sin(2*pi*t + pi/4) + 40;

% Ankle motion (degrees)
ankle_angle_deg = 15 * sin(2*pi*t - pi/6);

% Convert angles to radians for calculations
hip_angle = deg2rad(hip_angle_deg);
knee_angle = deg2rad(knee_angle_deg);
ankle_angle = deg2rad(ankle_angle_deg);

%% SECTION 4: CALCULATING JOINT POSITIONS
% The hip is fixed and the leg extends vertically downward

% Hip coordinates
hip_x = zeros(size(t));
hip_y = zeros(size(t));

% Knee coordinates
knee_x = L_thigh * sin(hip_angle);
knee_y = -L_thigh * cos(hip_angle);

% Ankle coordinates
ankle_x = knee_x + L_shank * sin(hip_angle - knee_angle);
ankle_y = knee_y - L_shank * cos(hip_angle - knee_angle);

%% SECTION 5: ESTIMATING KNEE TORQUE
% Simplified rigid body dynamics

% Moment of inertia of shank
I_shank = (1/3) * m_shank * L_shank^2;

% Angular velocity of knee
knee_velocity = gradient(knee_angle, t);

% Angular acceleration of knee
knee_acceleration = gradient(knee_velocity, t);

% Knee torque equation
torque_knee = I_shank * knee_acceleration + ...
              m_shank * g * (L_shank/2) .* sin(knee_angle);

%% SECTION 6: ANIMATING LEG MOVEMENT
% Visualize the simulated gait motion

figure('Color','white')

for i = 1:length(t)

    clf

    % Draw thigh segment
    plot([hip_x(i) knee_x(i)], [hip_y(i) knee_y(i)], ...
        'LineWidth',6)

    hold on

    % Draw shank segment
    plot([knee_x(i) ankle_x(i)], [knee_y(i) ankle_y(i)], ...
        'LineWidth',6)

    % Draw joints
    scatter(hip_x(i),hip_y(i),100,'filled')
    scatter(knee_x(i),knee_y(i),100,'filled')
    scatter(ankle_x(i),ankle_y(i),100,'filled')

    axis equal
    axis([-0.6 0.6 -1 0.2])

    title('Prosthetic Knee Gait Simulation')

    xlabel('X Position (m)')
    ylabel('Y Position (m)')

    grid on

    drawnow

end

%% SECTION 7: JOINT ANGLES DURING WALKING
% Shows how each joint changes through the gait cycle

figure('Color','white')

plot(t, hip_angle_deg,'LineWidth',2)
hold on

plot(t, knee_angle_deg,'LineWidth',2)

plot(t, ankle_angle_deg,'LineWidth',2)

xlabel('Time (seconds)')
ylabel('Joint Angle (degrees)')

title('Joint Angles During Walking Gait Cycle')

legend('Hip','Knee','Ankle')

grid on

%% SECTION 8: KNEE TORQUE ANALYSIS
% Estimated torque required at prosthetic knee

figure('Color','white')

plot(t, torque_knee,'LineWidth',2)

xlabel('Time (seconds)')
ylabel('Torque (Nm)')

title('Estimated Knee Torque During Gait Cycle')

grid on

Initial upload of prosthetic knee gait simulation
