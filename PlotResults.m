
% Script that plots the results for the paper, after computation by
% 'RunMe_deconv.m'
%
% Created by Luca Rossini on 27 October 2024
% Contributors: Luca Rossini, Andreés Cotorruelo
%
% Last update 29 October 2024
% E-mail: luca.rossini@ulb.be
%


%% Definition of the plot colors

colors = [0 0.4470 0.7410;
0.8500 0.3250 0.0980;
0.9290 0.6940 0.1250;
0.4940 0.1840 0.5560;
0.4660 0.6740 0.1880;
0.3010 0.7450 0.9330;
0.6350 0.0780 0.1840];


%% Plot the results of Bruchus rufimanus in a single mosaic plot.
%
% Each line of the plot corresponds to a different temperature, while
% columns indicate the life stages


%% EGG SUBSTAGE S1

figure('Name', 'Results - Bruchus rufimanus')

sgtitle(['Bruchus rufimanus: estimated differential representations - Egg substage S1'])

    % Exp 1 - 12.4 +/- 0.4 °C

subplot(4, 3, 1)

hold on
stairs([0; w_S1_1; 0], LineWidth=2);

title('12.4 ± 0.4 °C')
set(gca,"XLim",[0 44])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 2 - 14.9 +/- 0.9 °C

subplot(4, 3, 2)

hold on
stairs([0; w_S1_2; 0], LineWidth=2);

title('14.9 ± 0.9 °C')
set(gca,"XLim",[0 12])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 3 - 17.7 +/- 0.4 °C

subplot(4, 3, 3)

hold on
stairs([0; w_S1_3; 0], LineWidth=2);

title('17.7 ± 0.4 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 4 - 20.5 +/- 0.5 °C

subplot(4, 3, 4)

hold on
stairs([0; w_S1_4; 0], LineWidth=2);

title('20.5 ± 0.5 °C')
set(gca,"XLim",[0 16])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 5 - 22 +/- 1 °C

subplot(4, 3, 5)

hold on
stairs([0; w_S1_5; 0], LineWidth=2);

title('22 ± 1 °C')
set(gca,"XLim",[0 14])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 6 - 23 +/- 2 °C

subplot(4, 3, 6)

hold on
stairs([0; w_S1_6; 0], LineWidth=2);

title('23 ± 2 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 7 - 23.4 +/- 0.6 °C

subplot(4, 3, 7)

hold on
stairs([0; w_S1_7; 0], LineWidth=2);

title('23.4 ± 0.6 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 8 - 28.0 +/- 0.5 °C

subplot(4, 3, 8)

hold on
stairs([0; w_S1_8; 0], LineWidth=2);

title('28.0 ± 0.5 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 9 - 31.1 +/- 0.4 °C

subplot(4, 3, 9)

hold on
stairs([0; w_S1_9; 0], LineWidth=2);

title('31.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 10 - 35.1 +/- 0.4 °C

subplot(4, 3, 10)

hold on
stairs([0; w_S1_10; 0], LineWidth=2);

title('35.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 11 - 40.0 +/- 0.4 °C

subplot(4, 3, 11)

hold on
stairs([0; w_S1_11; 0], LineWidth=2);

title('40.0 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')


%% EGG SUBSTAGE S2

figure('Name', 'Results - Bruchus rufimanus')

sgtitle(['Bruchus rufimanus: estimated differential representations - Egg substage S2'])

    % Exp 1 - 12.4 +/- 0.4 °C

subplot(4, 3, 1)

hold on
stairs([0; w_S2_1; 0], LineWidth=2);

title('12.4 ± 0.4 °C')
set(gca,"XLim",[0 44])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 2 - 14.9 +/- 0.9 °C

subplot(4, 3, 2)

hold on
stairs([0; w_S2_2; 0], LineWidth=2);

title('14.9 ± 0.9 °C')
set(gca,"XLim",[0 30])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 3 - 17.7 +/- 0.4 °C

subplot(4, 3, 3)

hold on
stairs([0; w_S2_3; 0], LineWidth=2);

title('17.7 ± 0.4 °C')
set(gca,"XLim",[0 16])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 4 - 20.5 +/- 0.5 °C

subplot(4, 3, 4)

hold on
stairs([0; w_S2_4; 0], LineWidth=2);

title('20.5 ± 0.5 °C')
set(gca,"XLim",[0 16])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 5 - 22 +/- 1 °C

subplot(4, 3, 5)

hold on
stairs([0; w_S2_5; 0], LineWidth=2);

title('22 ± 1 °C')
set(gca,"XLim",[0 12])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 6 - 23 +/- 2 °C

subplot(4, 3, 6)

hold on
stairs([0; w_S2_6; 0], LineWidth=2);

title('23 ± 2 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 7 - 23.4 +/- 0.6 °C

subplot(4, 3, 7)

hold on
stairs([0; w_S2_7; 0], LineWidth=2);

title('23.4 ± 0.6 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 8 - 28.0 +/- 0.5 °C

subplot(4, 3, 8)

hold on
stairs([0; w_S2_8; 0], LineWidth=2);

title('28.0 ± 0.5 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 9 - 31.1 +/- 0.4 °C

subplot(4, 3, 9)

hold on
stairs([0; w_S2_9; 0], LineWidth=2);

title('31.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 10 - 35.1 +/- 0.4 °C

subplot(4, 3, 10)

hold on
stairs([0; w_S2_10; 0], LineWidth=2);

title('35.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 11 - 40.0 +/- 0.4 °C

subplot(4, 3, 11)

hold on
stairs([0; w_S2_11; 0], LineWidth=2);

title('40.0 ± 0.4 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')


%% EGG SUBSTAGE S3

figure('Name', 'Results - Bruchus rufimanus')

sgtitle(['Bruchus rufimanus: estimated differential representations - Egg substage S3'])

    % Exp 1 - 12.4 +/- 0.4 °C

subplot(4, 3, 1)

hold on
stairs([0; w_S3_1; 0], LineWidth=2);

title('12.4 ± 0.4 °C')
set(gca,"XLim",[0 44])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 2 - 14.9 +/- 0.9 °C

subplot(4, 3, 2)

hold on
stairs([0; w_S3_2; 0], LineWidth=2);

title('14.9 ± 0.9 °C')
set(gca,"XLim",[0 34])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 3 - 17.7 +/- 0.4 °C

subplot(4, 3, 3)

hold on
stairs([0; w_S3_3; 0], LineWidth=2);

title('17.7 ± 0.4 °C')
set(gca,"XLim",[0 18])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 4 - 20.5 +/- 0.5 °C

subplot(4, 3, 4)

hold on
stairs([0; w_S3_4; 0], LineWidth=2);

title('20.5 ± 0.5 °C')
set(gca,"XLim",[0 16])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 5 - 22 +/- 1 °C

subplot(4, 3, 5)

hold on
stairs([0; w_S3_5; 0], LineWidth=2);

title('22 ± 1 °C')
set(gca,"XLim",[0 12])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 6 - 23 +/- 2 °C

subplot(4, 3, 6)

hold on
stairs([0; w_S3_6; 0], LineWidth=2);

title('23 ± 2 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 7 - 23.4 +/- 0.6 °C

subplot(4, 3, 7)

hold on
stairs([0; w_S3_7; 0], LineWidth=2);

title('23.4 ± 0.6 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 8 - 28.0 +/- 0.5 °C

subplot(4, 3, 8)

hold on
stairs([0; w_S3_8; 0], LineWidth=2);

title('28.0 ± 0.5 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 9 - 31.1 +/- 0.4 °C

subplot(4, 3, 9)

hold on
stairs([0; w_S3_9; 0], LineWidth=2);

title('31.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 10 - 35.1 +/- 0.4 °C

subplot(4, 3, 10)

hold on
stairs([0; w_S3_10; 0], LineWidth=2);

title('35.1 ± 0.4 °C')
set(gca,"XLim",[0 6])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 11 - 40.0 +/- 0.4 °C

subplot(4, 3, 11)

hold on
stairs([0; w_S3_11; 0], LineWidth=2);

title('40.0 ± 0.4 °C')
set(gca,"XLim",[0 8])
set(gca,"YLim",[0 1])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')


%% EGG SUBSTAGE S4

figure('Name', 'Results - Bruchus rufimanus')

sgtitle(['Bruchus rufimanus: estimated differential representations - Egg substage S4'])

    % Exp 1 - 12.4 +/- 0.4 °C

subplot(4, 3, 1)

hold on
stairs([0; w_S4_1; 0], LineWidth=2);

title('12.4 ± 0.4 °C')
set(gca,"XLim",[0 42])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 2 - 14.9 +/- 0.9 °C

subplot(4, 3, 2)

hold on
stairs([0; w_S4_2; 0], LineWidth=2);

title('14.9 ± 0.9 °C')
set(gca,"XLim",[0 34])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 3 - 17.7 +/- 0.4 °C

subplot(4, 3, 3)

hold on
stairs([0; w_S4_3; 0], LineWidth=2);

title('17.7 ± 0.4 °C')
set(gca,"XLim",[0 18])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 4 - 20.5 +/- 0.5 °C

subplot(4, 3, 4)

hold on
stairs([0; w_S4_4; 0], LineWidth=2);

title('20.5 ± 0.5 °C')
set(gca,"XLim",[0 16])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 5 - 22 +/- 1 °C

subplot(4, 3, 5)

hold on
stairs([0; w_S4_5; 0], LineWidth=2);

title('22 ± 1 °C')
set(gca,"XLim",[0 14])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 6 - 23 +/- 2 °C

subplot(4, 3, 6)

hold on
stairs([0; w_S4_6; 0], LineWidth=2);

title('23 ± 2 °C')
set(gca,"XLim",[0 12])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 7 - 23.4 +/- 0.6 °C

subplot(4, 3, 7)

hold on
stairs([0; w_S4_7; 0], LineWidth=2);

title('23.4 ± 0.6 °C')
set(gca,"XLim",[0 12])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 8 - 28.0 +/- 0.5 °C

subplot(4, 3, 8)

hold on
stairs([0; w_S4_8; 0], LineWidth=2);

title('28.0 ± 0.5 °C')
set(gca,"XLim",[0 10])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 9 - 31.1 +/- 0.4 °C

subplot(4, 3, 9)

hold on
stairs([0; w_S4_9; 0], LineWidth=2);

title('31.1 ± 0.4 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 10 - 35.1 +/- 0.4 °C

subplot(4, 3, 10)

hold on
stairs([0; w_S4_10; 0], LineWidth=2);

title('35.1 ± 0.4 °C')
set(gca,"XLim",[0 8])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')

    % Exp 11 - 40.0 +/- 0.4 °C

subplot(4, 3, 11)

hold on
stairs([0; w_S4_11; 0], LineWidth=2);

title('40.0 ± 0.4 °C')
set(gca,"XLim",[0 8])
set(gca,"YLim",[0 1])
xlabel('Days')
ylabel('Normalised count')
fontsize(14, 'points')
