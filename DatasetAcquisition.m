
% Acquisition of the data needed by RunMe_deconv.m file
%
% Created by Luca Rossini on 03 November 2024
% Contributors: Luca Rossini
%
% Last update 03 November 2024
% E-mail: luca.rossini@ulb.be


% This script read the Excel file 'DataEggs.xlsx' and assign its content
% to specific arrays.


%% Importing Cohorts - Development
     
    % Reading the Excel tab

DataEggs = readtable('DataEggs.xlsx', 'Sheet', 'DataEggs');

    % Assigning 12.4 +/- 0.4 C - Development

Dev_1 = DataEggs{3:46, 2:5};

    % Assigning 14.9 +/- 0.9 C - Development

Dev_2 = DataEggs{3:35, 8:11};

    % Assigning 17.7 +/- 0.4 C - Development

Dev_3 = DataEggs{3:20, 14:17};

    % Assigning 20.5 +/- 0.5 C - Development

Dev_4 = DataEggs{3:17, 20:23};

    % Assigning 22 +/- 1 C - Development

Dev_5 = DataEggs{3:14, 26:29};

    % Assigning 23 +/- 2 C - Development

Dev_6 = DataEggs{3:12, 32:35};

    % Assigning 23.4 +/- 0.6 C - Development

Dev_7 = DataEggs{3:12, 38:41};

    % Assigning 28.0 +/- 0.5 C - Development

Dev_8 = DataEggs{3:9, 44:47};

    % Assigning 31.1 +/- 0.4 C - Development

Dev_9 = DataEggs{3:7, 50:53};

    % Assigning 35.1 +/- 0.4 C - Development

Dev_10 = DataEggs{3:8, 56:59};

    % Assigning 40.0 +/- 0.4 C - Development

Dev_11 = DataEggs{3:8, 62:65};


%% Importing Cohorts - Mortality

    % Assigning 12.4 +/- 0.4 C - Mortality

Mort_1 = DataEggs{55:98, 2:5};

    % Assigning 14.9 +/- 0.9 C - Mortality

Mort_2 = DataEggs{55:87, 8:11};

    % Assigning 17.7 +/- 0.4 C - Mortality

Mort_3 = DataEggs{55:72, 14:17};

    % Assigning 20.5 +/- 0.5 C - Mortality

Mort_4 = DataEggs{55:69, 20:23};

    % Assigning 22 +/- 1 C - Mortality

Mort_5 = DataEggs{55:66, 26:29};

    % Assigning 23 +/- 2 C - Mortality

Mort_6 = DataEggs{55:64, 32:35};

    % Assigning 23.4 +/- 0.6 C - Mortality

Mort_7 = DataEggs{55:64, 38:41};

    % Assigning 28.0 +/- 0.5 C - Mortality

Mort_8 = DataEggs{55:61, 44:47};

    % Assigning 31.1 +/- 0.4 C - Mortality

Mort_9 = DataEggs{55:59, 50:53};

    % Assigning 35.1 +/- 0.4 C - Mortality

Mort_10 = DataEggs{55:60, 56:59};

    % Assigning 40.0 +/- 0.4 C - Mortality

Mort_11 = DataEggs{55:60, 62:65};

