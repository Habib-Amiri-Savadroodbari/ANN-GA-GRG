% Grey Relational Analysis Optimization for Minimizing Multiple Responses
clear; close all; clc;
%% Input data (provided by the user)
data = [0.1000	0.1000	0.1000	0.1000	0.4844	0.1800
0.1000	0.9000	0.1000	0.1000	0.1915	0.1000
0.1000	0.1000	0.9000	0.1000	0.5906	0.2867
0.1000	0.9000	0.9000	0.1000	0.4689	0.4556
0.1000	0.5000	0.5000	0.5000	0.3416	0.3622
0.1000	0.1000	0.1000	0.9000	0.5192	0.2644
0.1000	0.9000	0.1000	0.9000	0.4487	0.2822
0.1000	0.1000	0.9000	0.9000	0.8606	0.6689
0.1000	0.9000	0.9000	0.9000	0.9000	0.3844
0.5000	0.5000	0.9000	0.1000	0.3215	0.4956
0.5000	0.9000	0.1000	0.5000	0.1000	0.1044
0.5000	0.5000	0.5000	0.5000	0.3471	0.3889
0.5000	0.9000	0.5000	0.5000	0.5430	0.5889
0.5000	0.1000	0.5000	0.9000	0.6538	0.4067
0.5000	0.5000	0.5000	0.9000	0.4021	0.4467
0.9000	0.9000	0.5000	0.1000	0.4314	0.6333
0.9000	0.1000	0.9000	0.1000	0.5485	0.8733
0.9000	0.9000	0.9000	0.1000	0.5458	0.5089
0.9000	0.5000	0.5000	0.5000	0.4533	0.2956
0.9000	0.1000	0.9000	0.5000	0.6254	0.7400
0.9000	0.1000	0.1000	0.9000	0.6025	0.6378
0.9000	0.5000	0.1000	0.9000	0.5485	0.9000
0.9000	0.9000	0.1000	0.9000	0.3426	0.3622
0.9000	0.9000	0.9000	0.9000	0.8835	0.5978];
%% Extract responses (CVm% and IPI)
Y1 = data(:, 5); % CVm% (Smaller-the-better)
Y2 = data(:, 6); % IPI (Smaller-the-better)
%% Normalization (Smaller-the-better, Equation 2)
Y1_norm = (max(Y1) - Y1) / (max(Y1) - min(Y1));
Y2_norm = (max(Y2) - Y2) / (max(Y2) - min(Y2));
%% Combine normalized responses
normalized_data = [Y1_norm, Y2_norm];
%% Calculate Grey Relational Coefficient (Equation 4)
distinguishing_coefficient = 0.5;
gray_relational_coefficients = zeros(size(normalized_data));
%%
delta_Y1 = abs(Y1_norm - 1); % Store delta values for Y1
delta_Y2 = abs(Y2_norm - 1); % Store delta values for Y2
%%
delta_min = min(min(abs(normalized_data - 1)));
delta_max = max(max(abs(normalized_data - 1)));
%%
for i = 1:size(normalized_data, 1)
    gray_relational_coefficients(i, 1) = (delta_min + distinguishing_coefficient * delta_max) / (delta_Y1(i) + distinguishing_coefficient * delta_max);
    gray_relational_coefficients(i, 2) = (delta_min + distinguishing_coefficient * delta_max) / (delta_Y2(i) + distinguishing_coefficient * delta_max);
end
%% Calculate Grey Relational Grade (GRG)
GRG = mean(gray_relational_coefficients, 2);
%% Identify unique levels for input variables
levels_twist = unique(data(:, 1));
levels_break_draft = unique(data(:, 2));
levels_spacer_size = unique(data(:, 3));
levels_overhang = unique(data(:, 4));
%% Calculate mean GRG for each level of input variables
mean_GRG_twist = arrayfun(@(x) mean(GRG(data(:, 1) == x)), levels_twist);
mean_GRG_break_draft = arrayfun(@(x) mean(GRG(data(:, 2) == x)), levels_break_draft);
mean_GRG_spacer_size = arrayfun(@(x) mean(GRG(data(:, 3) == x)), levels_spacer_size);
mean_GRG_overhang = arrayfun(@(x) mean(GRG(data(:, 4) == x)), levels_overhang);
%% Find optimal levels
[~, optimal_twist] = max(mean_GRG_twist);
[~, optimal_break_draft] = max(mean_GRG_break_draft);
[~, optimal_spacer_size] = max(mean_GRG_spacer_size);
[~, optimal_overhang] = max(mean_GRG_overhang);
%% Predict GRG for optimal levels (Equation 6)
ym = mean(GRG); % Overall mean GRG
q = 4; % Number of factors
GRG_optimal = ym + ...
    (mean_GRG_twist(optimal_twist) - ym) + ...
    (mean_GRG_break_draft(optimal_break_draft) - ym) + ...
    (mean_GRG_spacer_size(optimal_spacer_size) - ym) + ...
    (mean_GRG_overhang(optimal_overhang) - ym);
%% Display results
fprintf('Optimal Twist: %.2f\n', levels_twist(optimal_twist));
fprintf('Optimal Break Draft: %.2f\n', levels_break_draft(optimal_break_draft));
fprintf('Optimal Spacer Size: %.2f\n', levels_spacer_size(optimal_spacer_size));
fprintf('Optimal Overhang: %.2f\n', levels_overhang(optimal_overhang));
fprintf('Maximum Grey Relational Grade (GRG): %.4f\n', max(GRG));
fprintf('Predicted Grey Relational Grade for Optimal Levels: %.4f\n', GRG_optimal);