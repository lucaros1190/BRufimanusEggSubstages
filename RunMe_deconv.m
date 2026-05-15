
% This script takes in the information of a population in Cohort form, and
% treats the data to obtain population dynamics, to then compute the
% impulse response of each of the stages using the inverse convolution
% operation.
%
% Every stage is a system whose input is the number of individuals that
% enter a stage, and its output is the number of individuals that leave
% this stage.
%
% Created by Luca Rossini on 15 September 2024
% Last update: 11 October 2024 by Andrés Cotorruelo and Luca Rossini


%% PRE COMPUTATION CLEANUP AND DEFINITIONS

% Cleanup

close all
clear
clc

% Start timer

tic

% Load dataset from 'DataAcquisition.m'

run("DatasetAcquisition.m");

% Load the functions from Functions.m

Fun = Functions;


%% CASE STUDY: BRUCHUS RUFIMANUS - EGG substages

% Define the coefficients for the optimisation problem

alpha = 1;
beta = 1;


%% EXPERIMENT 1

    % Define the initial number of eggs:

N_1 = Dev_1(1,1);

    % Further computation of the impulse responses

data_1 = Dev_1;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_1);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_1 = [N_1 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_1 = [data_1(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_1 = [zeros(1, ncols); diff(Mort_1(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation1 = [zeros(1, ncols); diff(data_1, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_1 = - Deaths_1(2:end, 1) - DeltaPopulation1(2:end, 1);
    
    % Calculating the other stages

S2_S3_1 = S1_S2_1 - Deaths_1(2:end, 2) - DeltaPopulation1(2:end, 2);

S3_S4_1 = S2_S3_1 - Deaths_1(2:end, 3) - DeltaPopulation1(2:end, 3);

S4_L1_1 = S3_S4_1 - Deaths_1(2:end, 4) - DeltaPopulation1(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_1, Deaths_S11] = Fun.zerotrimmer(S1_S2_1, Deaths_1(:,1));

    % S2 stage

[S2_S3_1, Deaths_S21] = Fun.zerotrimmer(S2_S3_1, Deaths_1(:,2));

    % S3 stage

[S3_S4_1, Deaths_S31] = Fun.zerotrimmer(S3_S4_1, Deaths_1(:,3));

    % S4 stage

[S4_L1_1, Deaths_S41] = Fun.zerotrimmer(S4_L1_1, Deaths_1(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_1 = S1_S2_1 / N_1;
w_S1_1(isnan(w_S1_1)) = 0;

wd_S1_1 = Deaths_S11 / sum(Deaths_S11);
wd_S1_1(isnan(wd_S1_1)) = 0;

        % S2 Stage

S1_S2_1 = S1_S2_1 / sum(S1_S2_1);
S1_S2_1(isnan(S1_S2_1)) = 0;

S2_S3_1 = S2_S3_1 / sum(S2_S3_1);
S2_S3_1(isnan(S2_S3_1)) = 0;

Deaths_S21 = Deaths_S21 / sum(Deaths_S21);
Deaths_S21(isnan(Deaths_S21)) = 0;

[w_S2_1, wd_S2_1, r_S21] = Fun.deconv_MC(S1_S2_1, S2_S3_1, Deaths_S21, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_1 = S2_S3_1 / sum(S2_S3_1);
S2_S3_1(isnan(S2_S3_1)) = 0;

S3_S4_1 = S3_S4_1 / sum(S3_S4_1);
S3_S4_1(isnan(S3_S4_1)) = 0;

Deaths_S31 = Deaths_S31 / sum(Deaths_S31);
Deaths_S31(isnan(Deaths_S31)) = 0;

[w_S3_1, wd_S3_1, r_S31] = Fun.deconv_MC(S2_S3_1, S3_S4_1, Deaths_S31, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_1 = S3_S4_1 / sum(S3_S4_1);
S3_S4_1(isnan(S3_S4_1)) = 0;

S4_L1_1 = S4_L1_1 / sum(S4_L1_1);
S4_L1_1(isnan(S4_L1_1)) = 0;

Deaths_S41 = Deaths_S41 / sum(Deaths_S41);
Deaths_S41(isnan(Deaths_S41)) = 0;

[w_S4_1, wd_S4_1, r_S41] = Fun.deconv_MC(S3_S4_1, S4_L1_1, Deaths_S41, ...
                                         alpha, beta);


%% EXPERIMENT 2

    % Define the initial number of eggs:

N_2 = Dev_2(1,1);

    % Further computation of the impulse responses

data_2 = Dev_2;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_2);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_2 = [N_2 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_2 = [data_2(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_2 = [zeros(1, ncols); diff(Mort_2(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation2 = [zeros(1, ncols); diff(data_2, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_2 = - Deaths_2(2:end, 1) - DeltaPopulation2(2:end, 1);
    
    % Calculating the other stages

S2_S3_2 = S1_S2_2 - Deaths_2(2:end, 2) - DeltaPopulation2(2:end, 2);

S3_S4_2 = S2_S3_2 - Deaths_2(2:end, 3) - DeltaPopulation2(2:end, 3);

S4_L1_2 = S3_S4_2 - Deaths_2(2:end, 4) - DeltaPopulation2(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_2, Deaths_S12] = Fun.zerotrimmer(S1_S2_2, Deaths_2(:,1));

    % S2 stage

[S2_S3_2, Deaths_S22] = Fun.zerotrimmer(S2_S3_2, Deaths_2(:,2));

    % S3 stage

[S3_S4_2, Deaths_S32] = Fun.zerotrimmer(S3_S4_2, Deaths_2(:,3));

    % S4 stage

[S4_L1_2, Deaths_S42] = Fun.zerotrimmer(S4_L1_2, Deaths_2(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_2 = S1_S2_2 / N_2;
w_S1_2(isnan(w_S1_2)) = 0;

wd_S1_2 = Deaths_S12 / sum(Deaths_S12);
wd_S1_2(isnan(wd_S1_2)) = 0;

        % S2 Stage

S1_S2_2 = S1_S2_2 / sum(S1_S2_2);
S1_S2_2(isnan(S1_S2_2)) = 0;

S2_S3_2 = S2_S3_2 / sum(S2_S3_2);
S2_S3_2(isnan(S2_S3_2)) = 0;

Deaths_S22 = Deaths_S22 / sum(Deaths_S22);
Deaths_S22(isnan(Deaths_S22)) = 0;

[w_S2_2, wd_S2_2, r_S22] = Fun.deconv_MC(S1_S2_2, S2_S3_2, Deaths_S22, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_2 = S2_S3_2 / sum(S2_S3_2);
S2_S3_2(isnan(S2_S3_2)) = 0;

S3_S4_2 = S3_S4_2 / sum(S3_S4_2);
S3_S4_2(isnan(S3_S4_2)) = 0;

Deaths_S32 = Deaths_S32 / sum(Deaths_S32);
Deaths_S32(isnan(Deaths_S32)) = 0;

[w_S3_2, wd_S3_2, r_S32] = Fun.deconv_MC(S2_S3_2, S3_S4_2, Deaths_S32, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_2 = S3_S4_2 / sum(S3_S4_2);
S3_S4_2(isnan(S3_S4_2)) = 0;

S4_L1_2 = S4_L1_2 / sum(S4_L1_2);
S4_L1_2(isnan(S4_L1_2)) = 0;

Deaths_S42 = Deaths_S42 / sum(Deaths_S42);
Deaths_S42(isnan(Deaths_S42)) = 0;

[w_S4_2, wd_S4_2, r_S42] = Fun.deconv_MC(S3_S4_2, S4_L1_2, Deaths_S42, ...
                                         alpha, beta);


%% EXPERIMENT 3

    % Define the initial number of eggs:

N_3 = Dev_3(1,1);

    % Further computation of the impulse responses

data_3 = Dev_3;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_3);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_3 = [N_3 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_3 = [data_3(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_3 = [zeros(1, ncols); diff(Mort_3(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation3 = [zeros(1, ncols); diff(data_3, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_3 = - Deaths_3(2:end, 1) - DeltaPopulation3(2:end, 1);
    
    % Calculating the other stages

S2_S3_3 = S1_S2_3 - Deaths_3(2:end, 2) - DeltaPopulation3(2:end, 2);

S3_S4_3 = S2_S3_3 - Deaths_3(2:end, 3) - DeltaPopulation3(2:end, 3);

S4_L1_3 = S3_S4_3 - Deaths_3(2:end, 4) - DeltaPopulation3(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_3, Deaths_S13] = Fun.zerotrimmer(S1_S2_3, Deaths_3(:,1));

    % S2 stage

[S2_S3_3, Deaths_S23] = Fun.zerotrimmer(S2_S3_3, Deaths_3(:,2));

    % S3 stage

[S3_S4_3, Deaths_S33] = Fun.zerotrimmer(S3_S4_3, Deaths_3(:,3));

    % S4 stage

[S4_L1_3, Deaths_S43] = Fun.zerotrimmer(S4_L1_3, Deaths_3(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_3 = S1_S2_3 / N_3;
w_S1_3(isnan(w_S1_3)) = 0;

wd_S1_3 = Deaths_S13 / sum(Deaths_S13);
wd_S1_3(isnan(wd_S1_3)) = 0;

        % S2 Stage

S1_S2_3 = S1_S2_3 / sum(S1_S2_3);
S1_S2_3(isnan(S1_S2_3)) = 0;

S2_S3_3 = S2_S3_3 / sum(S2_S3_3);
S2_S3_3(isnan(S2_S3_3)) = 0;

Deaths_S23 = Deaths_S23 / sum(Deaths_S23);
Deaths_S23(isnan(Deaths_S23)) = 0;

[w_S2_3, wd_S2_3, r_S23] = Fun.deconv_MC(S1_S2_3, S2_S3_3, Deaths_S23, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_3 = S2_S3_3 / sum(S2_S3_3);
S2_S3_3(isnan(S2_S3_3)) = 0;

S3_S4_3 = S3_S4_3 / sum(S3_S4_3);
S3_S4_3(isnan(S3_S4_3)) = 0;

Deaths_S33 = Deaths_S33 / sum(Deaths_S33);
Deaths_S33(isnan(Deaths_S33)) = 0;

[w_S3_3, wd_S3_3, r_S33] = Fun.deconv_MC(S2_S3_3, S3_S4_3, Deaths_S33, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_3 = S3_S4_3 / sum(S3_S4_3);
S3_S4_3(isnan(S3_S4_3)) = 0;

S4_L1_3 = S4_L1_3 / sum(S4_L1_3);
S4_L1_3(isnan(S4_L1_3)) = 0;

Deaths_S43 = Deaths_S43 / sum(Deaths_S43);
Deaths_S43(isnan(Deaths_S43)) = 0;

[w_S4_3, wd_S4_3, r_S43] = Fun.deconv_MC(S3_S4_3, S4_L1_3, Deaths_S43, ...
                                         alpha, beta);


%% EXPERIMENT 4

    % Define the initial number of eggs:

N_4 = Dev_4(1,1);

    % Further computation of the impulse responses

data_4 = Dev_4;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_4);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_4 = [N_4 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_4 = [data_4(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_4 = [zeros(1, ncols); diff(Mort_4(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation4 = [zeros(1, ncols); diff(data_4, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_4 = - Deaths_4(2:end, 1) - DeltaPopulation4(2:end, 1);
    
    % Calculating the other stages

S2_S3_4 = S1_S2_4 - Deaths_4(2:end, 2) - DeltaPopulation4(2:end, 2);

S3_S4_4 = S2_S3_4 - Deaths_4(2:end, 3) - DeltaPopulation4(2:end, 3);

S4_L1_4 = S3_S4_4 - Deaths_4(2:end, 4) - DeltaPopulation4(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_4, Deaths_S14] = Fun.zerotrimmer(S1_S2_4, Deaths_4(:,1));

    % S2 stage

[S2_S3_4, Deaths_S24] = Fun.zerotrimmer(S2_S3_4, Deaths_4(:,2));

    % S3 stage

[S3_S4_4, Deaths_S34] = Fun.zerotrimmer(S3_S4_4, Deaths_4(:,3));

    % S4 stage

[S4_L1_4, Deaths_S44] = Fun.zerotrimmer(S4_L1_4, Deaths_4(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_4 = S1_S2_4 / N_4;
w_S1_4(isnan(w_S1_4)) = 0;

wd_S1_4 = Deaths_S14 / sum(Deaths_S14);
wd_S1_4(isnan(wd_S1_4)) = 0;

        % S2 Stage

S1_S2_4 = S1_S2_4 / sum(S1_S2_4);
S1_S2_4(isnan(S1_S2_4)) = 0;

S2_S3_4 = S2_S3_4 / sum(S2_S3_4);
S2_S3_4(isnan(S2_S3_4)) = 0;

Deaths_S24 = Deaths_S24 / sum(Deaths_S24);
Deaths_S24(isnan(Deaths_S24)) = 0;

[w_S2_4, wd_S2_4, r_S24] = Fun.deconv_MC(S1_S2_4, S2_S3_4, Deaths_S24, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_4 = S2_S3_4 / sum(S2_S3_4);
S2_S3_4(isnan(S2_S3_4)) = 0;

S3_S4_4 = S3_S4_4 / sum(S3_S4_4);
S3_S4_4(isnan(S3_S4_4)) = 0;

Deaths_S34 = Deaths_S34 / sum(Deaths_S34);
Deaths_S34(isnan(Deaths_S34)) = 0;

[w_S3_4, wd_S3_4, r_S34] = Fun.deconv_MC(S2_S3_4, S3_S4_4, Deaths_S34, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_4 = S3_S4_4 / sum(S3_S4_4);
S3_S4_4(isnan(S3_S4_4)) = 0;

S4_L1_4 = S4_L1_4 / sum(S4_L1_4);
S4_L1_4(isnan(S4_L1_4)) = 0;

Deaths_S44 = Deaths_S44 / sum(Deaths_S44);
Deaths_S44(isnan(Deaths_S44)) = 0;

[w_S4_4, wd_S4_4, r_S44] = Fun.deconv_MC(S3_S4_4, S4_L1_4, Deaths_S44, ...
                                         alpha, beta);


%% EXPERIMENT 5

    % Define the initial number of eggs:

N_5 = Dev_5(1,1);

    % Further computation of the impulse responses

data_5 = Dev_5;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_5);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_5 = [N_5 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_5 = [data_5(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_5 = [zeros(1, ncols); diff(Mort_5(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation5 = [zeros(1, ncols); diff(data_5, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_5 = - Deaths_5(2:end, 1) - DeltaPopulation5(2:end, 1);
    
    % Calculating the other stages

S2_S3_5 = S1_S2_5 - Deaths_5(2:end, 2) - DeltaPopulation5(2:end, 2);

S3_S4_5 = S2_S3_5 - Deaths_5(2:end, 3) - DeltaPopulation5(2:end, 3);

S4_L1_5 = S3_S4_5 - Deaths_5(2:end, 4) - DeltaPopulation5(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_5, Deaths_S15] = Fun.zerotrimmer(S1_S2_5, Deaths_5(:,1));

    % S2 stage

[S2_S3_5, Deaths_S25] = Fun.zerotrimmer(S2_S3_5, Deaths_5(:,2));

    % S3 stage

[S3_S4_5, Deaths_S35] = Fun.zerotrimmer(S3_S4_5, Deaths_5(:,3));

    % S4 stage

[S4_L1_5, Deaths_S45] = Fun.zerotrimmer(S4_L1_5, Deaths_5(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_5 = S1_S2_5 / N_5;
w_S1_5(isnan(w_S1_5)) = 0;

wd_S1_5 = Deaths_S15 / sum(Deaths_S15);
wd_S1_5(isnan(wd_S1_5)) = 0;

        % S2 Stage

S1_S2_5 = S1_S2_5 / sum(S1_S2_5);
S1_S2_5(isnan(S1_S2_5)) = 0;

S2_S3_5 = S2_S3_5 / sum(S2_S3_5);
S2_S3_5(isnan(S2_S3_5)) = 0;

Deaths_S25 = Deaths_S25 / sum(Deaths_S25);
Deaths_S25(isnan(Deaths_S25)) = 0;

[w_S2_5, wd_S2_5, r_S25] = Fun.deconv_MC(S1_S2_5, S2_S3_5, Deaths_S25, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_5 = S2_S3_5 / sum(S2_S3_5);
S2_S3_5(isnan(S2_S3_5)) = 0;

S3_S4_5 = S3_S4_5 / sum(S3_S4_5);
S3_S4_5(isnan(S3_S4_5)) = 0;

Deaths_S35 = Deaths_S35 / sum(Deaths_S35);
Deaths_S35(isnan(Deaths_S35)) = 0;

[w_S3_5, wd_S3_5, r_S35] = Fun.deconv_MC(S2_S3_5, S3_S4_5, Deaths_S35, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_5 = S3_S4_5 / sum(S3_S4_5);
S3_S4_5(isnan(S3_S4_5)) = 0;

S4_L1_5 = S4_L1_5 / sum(S4_L1_5);
S4_L1_5(isnan(S4_L1_5)) = 0;

Deaths_S45 = Deaths_S45 / sum(Deaths_S45);
Deaths_S45(isnan(Deaths_S45)) = 0;

[w_S4_5, wd_S4_5, r_S45] = Fun.deconv_MC(S3_S4_5, S4_L1_5, Deaths_S45, ...
                                         alpha, beta);


%% EXPERIMENT 6

    % Define the initial number of eggs:

N_6 = Dev_6(1,1);

    % Further computation of the impulse responses

data_6 = Dev_6;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_6);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_6 = [N_6 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_6 = [data_6(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_6 = [zeros(1, ncols); diff(Mort_6(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation6 = [zeros(1, ncols); diff(data_6, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_6 = - Deaths_6(2:end, 1) - DeltaPopulation6(2:end, 1);
    
    % Calculating the other stages

S2_S3_6 = S1_S2_6 - Deaths_6(2:end, 2) - DeltaPopulation6(2:end, 2);

S3_S4_6 = S2_S3_6 - Deaths_6(2:end, 3) - DeltaPopulation6(2:end, 3);

S4_L1_6 = S3_S4_6 - Deaths_6(2:end, 4) - DeltaPopulation6(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_6, Deaths_S16] = Fun.zerotrimmer(S1_S2_6, Deaths_6(:,1));

    % S2 stage

[S2_S3_6, Deaths_S26] = Fun.zerotrimmer(S2_S3_6, Deaths_6(:,2));

    % S3 stage

[S3_S4_6, Deaths_S36] = Fun.zerotrimmer(S3_S4_6, Deaths_6(:,3));

    % S4 stage

[S4_L1_6, Deaths_S46] = Fun.zerotrimmer(S4_L1_6, Deaths_6(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_6 = S1_S2_6 / N_6;
w_S1_6(isnan(w_S1_6)) = 0;

wd_S1_6 = Deaths_S16 / sum(Deaths_S16);
wd_S1_6(isnan(wd_S1_6)) = 0;

        % S2 Stage

S1_S2_6 = S1_S2_6 / sum(S1_S2_6);
S1_S2_6(isnan(S1_S2_6)) = 0;

S2_S3_6 = S2_S3_6 / sum(S2_S3_6);
S2_S3_6(isnan(S2_S3_6)) = 0;

Deaths_S26 = Deaths_S26 / sum(Deaths_S26);
Deaths_S26(isnan(Deaths_S26)) = 0;

[w_S2_6, wd_S2_6, r_S26] = Fun.deconv_MC(S1_S2_6, S2_S3_6, Deaths_S26, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_6 = S2_S3_6 / sum(S2_S3_6);
S2_S3_6(isnan(S2_S3_6)) = 0;

S3_S4_6 = S3_S4_6 / sum(S3_S4_6);
S3_S4_6(isnan(S3_S4_6)) = 0;

Deaths_S36 = Deaths_S36 / sum(Deaths_S36);
Deaths_S36(isnan(Deaths_S36)) = 0;

[w_S3_6, wd_S3_6, r_S36] = Fun.deconv_MC(S2_S3_6, S3_S4_6, Deaths_S36, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_6 = S3_S4_6 / sum(S3_S4_6);
S3_S4_6(isnan(S3_S4_6)) = 0;

S4_L1_6 = S4_L1_6 / sum(S4_L1_6);
S4_L1_6(isnan(S4_L1_6)) = 0;

Deaths_S46 = Deaths_S46 / sum(Deaths_S46);
Deaths_S46(isnan(Deaths_S46)) = 0;

[w_S4_6, wd_S4_6, r_S46] = Fun.deconv_MC(S3_S4_6, S4_L1_6, Deaths_S46, ...
                                         alpha, beta);


%% EXPERIMENT 7

    % Define the initial number of eggs:

N_7 = Dev_7(1,1);

    % Further computation of the impulse responses

data_7 = Dev_7;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_7);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_7 = [N_7 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_7 = [data_7(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_7 = [zeros(1, ncols); diff(Mort_7(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation7 = [zeros(1, ncols); diff(data_7, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_7 = - Deaths_7(2:end, 1) - DeltaPopulation7(2:end, 1);
    
    % Calculating the other stages

S2_S3_7 = S1_S2_7 - Deaths_7(2:end, 2) - DeltaPopulation7(2:end, 2);

S3_S4_7 = S2_S3_7 - Deaths_7(2:end, 3) - DeltaPopulation7(2:end, 3);

S4_L1_7 = S3_S4_7 - Deaths_7(2:end, 4) - DeltaPopulation7(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_7, Deaths_S17] = Fun.zerotrimmer(S1_S2_7, Deaths_7(:,1));

    % S2 stage

[S2_S3_7, Deaths_S27] = Fun.zerotrimmer(S2_S3_7, Deaths_7(:,2));

    % S3 stage

[S3_S4_7, Deaths_S37] = Fun.zerotrimmer(S3_S4_7, Deaths_7(:,3));

    % S4 stage

[S4_L1_7, Deaths_S47] = Fun.zerotrimmer(S4_L1_7, Deaths_7(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_7 = S1_S2_7 / N_7;
w_S1_7(isnan(w_S1_7)) = 0;

wd_S1_7 = Deaths_S17 / sum(Deaths_S17);
wd_S1_7(isnan(wd_S1_7)) = 0;

        % S2 Stage

S1_S2_7 = S1_S2_7 / sum(S1_S2_7);
S1_S2_7(isnan(S1_S2_7)) = 0;

S2_S3_7 = S2_S3_7 / sum(S2_S3_7);
S2_S3_7(isnan(S2_S3_7)) = 0;

Deaths_S27 = Deaths_S27 / sum(Deaths_S27);
Deaths_S27(isnan(Deaths_S27)) = 0;

[w_S2_7, wd_S2_7, r_S27] = Fun.deconv_MC(S1_S2_7, S2_S3_7, Deaths_S27, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_7 = S2_S3_7 / sum(S2_S3_7);
S2_S3_7(isnan(S2_S3_7)) = 0;

S3_S4_7 = S3_S4_7 / sum(S3_S4_7);
S3_S4_7(isnan(S3_S4_7)) = 0;

Deaths_S37 = Deaths_S37 / sum(Deaths_S37);
Deaths_S37(isnan(Deaths_S37)) = 0;

[w_S3_7, wd_S3_7, r_S37] = Fun.deconv_MC(S2_S3_7, S3_S4_7, Deaths_S37, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_7 = S3_S4_7 / sum(S3_S4_7);
S3_S4_7(isnan(S3_S4_7)) = 0;

S4_L1_7 = S4_L1_7 / sum(S4_L1_7);
S4_L1_7(isnan(S4_L1_7)) = 0;

Deaths_S47 = Deaths_S47 / sum(Deaths_S47);
Deaths_S47(isnan(Deaths_S47)) = 0;

[w_S4_7, wd_S4_7, r_S47] = Fun.deconv_MC(S3_S4_7, S4_L1_7, Deaths_S47, ...
                                         alpha, beta);


%% EXPERIMENT 8

    % Define the initial number of eggs:

N_8 = Dev_8(1,1);

    % Further computation of the impulse responses

data_8 = Dev_8;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_8);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_8 = [N_8 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_8 = [data_8(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_8 = [zeros(1, ncols); diff(Mort_8(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation8 = [zeros(1, ncols); diff(data_8, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_8 = - Deaths_8(2:end, 1) - DeltaPopulation8(2:end, 1);
    
    % Calculating the other stages

S2_S3_8 = S1_S2_8 - Deaths_8(2:end, 2) - DeltaPopulation8(2:end, 2);

S3_S4_8 = S2_S3_8 - Deaths_8(2:end, 3) - DeltaPopulation8(2:end, 3);

S4_L1_8 = S3_S4_8 - Deaths_8(2:end, 4) - DeltaPopulation8(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_8, Deaths_S18] = Fun.zerotrimmer(S1_S2_8, Deaths_8(:,1));

    % S2 stage

[S2_S3_8, Deaths_S28] = Fun.zerotrimmer(S2_S3_8, Deaths_8(:,2));

    % S3 stage

[S3_S4_8, Deaths_S38] = Fun.zerotrimmer(S3_S4_8, Deaths_8(:,3));

    % S4 stage

[S4_L1_8, Deaths_S48] = Fun.zerotrimmer(S4_L1_8, Deaths_8(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_8 = S1_S2_8 / N_8;
w_S1_8(isnan(w_S1_8)) = 0;

wd_S1_8 = Deaths_S18 / sum(Deaths_S18);
wd_S1_8(isnan(wd_S1_8)) = 0;

        % S2 Stage

S1_S2_8 = S1_S2_8 / sum(S1_S2_8);
S1_S2_8(isnan(S1_S2_8)) = 0;

S2_S3_8 = S2_S3_8 / sum(S2_S3_8);
S2_S3_8(isnan(S2_S3_8)) = 0;

Deaths_S28 = Deaths_S28 / sum(Deaths_S28);
Deaths_S28(isnan(Deaths_S28)) = 0;

[w_S2_8, wd_S2_8, r_S28] = Fun.deconv_MC(S1_S2_8, S2_S3_8, Deaths_S28, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_8 = S2_S3_8 / sum(S2_S3_8);
S2_S3_8(isnan(S2_S3_8)) = 0;

S3_S4_8 = S3_S4_8 / sum(S3_S4_8);
S3_S4_8(isnan(S3_S4_8)) = 0;

Deaths_S38 = Deaths_S38 / sum(Deaths_S38);
Deaths_S38(isnan(Deaths_S38)) = 0;

[w_S3_8, wd_S3_8, r_S38] = Fun.deconv_MC(S2_S3_8, S3_S4_8, Deaths_S38, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_8 = S3_S4_8 / sum(S3_S4_8);
S3_S4_8(isnan(S3_S4_8)) = 0;

S4_L1_8 = S4_L1_8 / sum(S4_L1_8);
S4_L1_8(isnan(S4_L1_8)) = 0;

Deaths_S48 = Deaths_S48 / sum(Deaths_S48);
Deaths_S48(isnan(Deaths_S48)) = 0;

[w_S4_8, wd_S4_8, r_S48] = Fun.deconv_MC(S3_S4_8, S4_L1_8, Deaths_S48, ...
                                         alpha, beta);


%% EXPERIMENT 9

    % Define the initial number of eggs:

N_9 = Dev_9(1,1);

    % Further computation of the impulse responses

data_9 = Dev_9;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_9);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_9 = [N_9 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_9 = [data_9(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_9 = [zeros(1, ncols); diff(Mort_9(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation9 = [zeros(1, ncols); diff(data_9, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_9 = - Deaths_9(2:end, 1) - DeltaPopulation9(2:end, 1);
    
    % Calculating the other stages

S2_S3_9 = S1_S2_9 - Deaths_9(2:end, 2) - DeltaPopulation9(2:end, 2);

S3_S4_9 = S2_S3_9 - Deaths_9(2:end, 3) - DeltaPopulation9(2:end, 3);

S4_L1_9 = S3_S4_9 - Deaths_9(2:end, 4) - DeltaPopulation9(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_9, Deaths_S19] = Fun.zerotrimmer(S1_S2_9, Deaths_9(:,1));

    % S2 stage

[S2_S3_9, Deaths_S29] = Fun.zerotrimmer(S2_S3_9, Deaths_9(:,2));

    % S3 stage

[S3_S4_9, Deaths_S39] = Fun.zerotrimmer(S3_S4_9, Deaths_9(:,3));

    % S4 stage

[S4_L1_9, Deaths_S49] = Fun.zerotrimmer(S4_L1_9, Deaths_9(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_9 = S1_S2_9 / N_9;
w_S1_9(isnan(w_S1_9)) = 0;

wd_S1_9 = Deaths_S19 / sum(Deaths_S19);
wd_S1_9(isnan(wd_S1_9)) = 0;

        % S2 Stage

S1_S2_9 = S1_S2_9 / sum(S1_S2_9);
S1_S2_9(isnan(S1_S2_9)) = 0;

S2_S3_9 = S2_S3_9 / sum(S2_S3_9);
S2_S3_9(isnan(S2_S3_9)) = 0;

Deaths_S29 = Deaths_S29 / sum(Deaths_S29);
Deaths_S29(isnan(Deaths_S29)) = 0;

[w_S2_9, wd_S2_9, r_S29] = Fun.deconv_MC(S1_S2_9, S2_S3_9, Deaths_S29, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_9 = S2_S3_9 / sum(S2_S3_9);
S2_S3_9(isnan(S2_S3_9)) = 0;

S3_S4_9 = S3_S4_9 / sum(S3_S4_9);
S3_S4_9(isnan(S3_S4_9)) = 0;

Deaths_S39 = Deaths_S39 / sum(Deaths_S39);
Deaths_S39(isnan(Deaths_S39)) = 0;

[w_S3_9, wd_S3_9, r_S39] = Fun.deconv_MC(S2_S3_9, S3_S4_9, Deaths_S39, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_9 = S3_S4_9 / sum(S3_S4_9);
S3_S4_9(isnan(S3_S4_9)) = 0;

S4_L1_9 = S4_L1_9 / sum(S4_L1_9);
S4_L1_9(isnan(S4_L1_9)) = 0;

Deaths_S49 = Deaths_S49 / sum(Deaths_S49);
Deaths_S49(isnan(Deaths_S49)) = 0;

[w_S4_9, wd_S4_9, r_S49] = Fun.deconv_MC(S3_S4_9, S4_L1_9, Deaths_S49, ...
                                         alpha, beta);


%% EXPERIMENT 10

    % Define the initial number of eggs:

N_10 = Dev_10(1,1);

    % Further computation of the impulse responses

data_10 = Dev_10;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_10);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_10 = [N_10 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_10 = [data_10(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_10 = [zeros(1, ncols); diff(Mort_10(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation10 = [zeros(1, ncols); diff(data_10, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_10 = - Deaths_10(2:end, 1) - DeltaPopulation10(2:end, 1);
    
    % Calculating the other stages

S2_S3_10 = S1_S2_10 - Deaths_10(2:end, 2) - DeltaPopulation10(2:end, 2);

S3_S4_10 = S2_S3_10 - Deaths_10(2:end, 3) - DeltaPopulation10(2:end, 3);

S4_L1_10 = S3_S4_10 - Deaths_10(2:end, 4) - DeltaPopulation10(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_10, Deaths_S110] = Fun.zerotrimmer(S1_S2_10, Deaths_10(:,1));

    % S2 stage

[S2_S3_10, Deaths_S210] = Fun.zerotrimmer(S2_S3_10, Deaths_10(:,2));

    % S3 stage

[S3_S4_10, Deaths_S310] = Fun.zerotrimmer(S3_S4_10, Deaths_10(:,3));

    % S4 stage

[S4_L1_10, Deaths_S410] = Fun.zerotrimmer(S4_L1_10, Deaths_10(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_10 = S1_S2_10 / N_10;
w_S1_10(isnan(w_S1_10)) = 0;

wd_S1_10 = Deaths_S110 / sum(Deaths_S110);
wd_S1_10(isnan(wd_S1_10)) = 0;

        % S2 Stage

S1_S2_10 = S1_S2_10 / sum(S1_S2_10);
S1_S2_10(isnan(S1_S2_10)) = 0;

S2_S3_10 = S2_S3_10 / sum(S2_S3_10);
S2_S3_10(isnan(S2_S3_10)) = 0;

Deaths_S210 = Deaths_S210 / sum(Deaths_S210);
Deaths_S210(isnan(Deaths_S210)) = 0;

[w_S2_10, wd_S2_10, r_S210] = Fun.deconv_MC(S1_S2_10, S2_S3_10, Deaths_S210, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_10 = S2_S3_10 / sum(S2_S3_10);
S2_S3_10(isnan(S2_S3_10)) = 0;

S3_S4_10 = S3_S4_10 / sum(S3_S4_10);
S3_S4_10(isnan(S3_S4_10)) = 0;

Deaths_S310 = Deaths_S310 / sum(Deaths_S310);
Deaths_S310(isnan(Deaths_S310)) = 0;

[w_S3_10, wd_S3_10, r_S310] = Fun.deconv_MC(S2_S3_10, S3_S4_10, Deaths_S310, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_10 = S3_S4_10 / sum(S3_S4_10);
S3_S4_10(isnan(S3_S4_10)) = 0;

S4_L1_10 = S4_L1_10 / sum(S4_L1_10);
S4_L1_10(isnan(S4_L1_10)) = 0;

Deaths_S410 = Deaths_S410 / sum(Deaths_S410);
Deaths_S410(isnan(Deaths_S410)) = 0;

[w_S4_10, wd_S4_10, r_S410] = Fun.deconv_MC(S3_S4_10, S4_L1_10, Deaths_S410, ...
                                         alpha, beta);


%% EXPERIMENT 11

    % Define the initial number of eggs:

N_11 = Dev_11(1,1);

    % Further computation of the impulse responses

data_11 = Dev_11;

    % Define the number of columns and rows

[nrows, ncols] = size(Dev_11);
    
    % Create the first line of the dataset containing the t_0 values

N_temp_11 = [N_11 zeros(1, ncols)];

    % Remove first column because it's the time; add in the data
    % corresponding to t_0

data_11 = [data_11(:,1:end)];
    
    % The information about the deaths of the individuals is in cumulative
    % form. Transform it into differential form. Note that I need to pad it
    % with one zero at the beginning to account for t1-t0.
    
Deaths_11 = [zeros(1, ncols); diff(Mort_11(:, 1:end), 1, 1)];

    % Compute the variation in population for each of the stages. Pad again
    % with zeros in the beginning

DeltaPopulation11 = [zeros(1, ncols); diff(data_11, 1, 1)];

    % The last piece of information we need is the number of individuals
    % that come in a particular stage. We can do this column by column.
    % Note that we don't need to do it for the first stage, because the
    % first input is the number of laid eggs and corresponds to
    % u(t) = N * delta(t)

inputcol = [zeros(nrows-1,1)];

    % Adjusting the S1 stage

S1_S2_11 = - Deaths_11(2:end, 1) - DeltaPopulation11(2:end, 1);
    
    % Calculating the other stages

S2_S3_11 = S1_S2_11 - Deaths_11(2:end, 2) - DeltaPopulation11(2:end, 2);

S3_S4_11 = S2_S3_11 - Deaths_11(2:end, 3) - DeltaPopulation11(2:end, 3);

S4_L1_11 = S3_S4_11 - Deaths_11(2:end, 4) - DeltaPopulation11(2:end, 4);

     
    % Remove trailing zeroes

    % Development and mortality: it adapts the length of the vectors 
    % accordingly, adding zeroes on the tail of the shorter one

    % S1 stage

[S1_S2_11, Deaths_S111] = Fun.zerotrimmer(S1_S2_11, Deaths_11(:,1));

    % S2 stage

[S2_S3_11, Deaths_S211] = Fun.zerotrimmer(S2_S3_11, Deaths_11(:,2));

    % S3 stage

[S3_S4_11, Deaths_S311] = Fun.zerotrimmer(S3_S4_11, Deaths_11(:,3));

    % S4 stage

[S4_L1_11, Deaths_S411] = Fun.zerotrimmer(S4_L1_11, Deaths_11(:,4));

    % Compute the impulse responses - Estimate the differential 
    % representation of life tables!
    %
    % NOTE: the experimental impulse responses shoud be normalised before
    % entering the function deconv_MC

        % S1 stage

w_S1_11 = S1_S2_11 / N_11;
w_S1_11(isnan(w_S1_11)) = 0;

wd_S1_11 = Deaths_S111 / sum(Deaths_S111);
wd_S1_11(isnan(wd_S1_11)) = 0;

        % S2 Stage

S1_S2_11 = S1_S2_11 / sum(S1_S2_11);
S1_S2_11(isnan(S1_S2_11)) = 0;

S2_S3_11 = S2_S3_11 / sum(S2_S3_11);
S2_S3_11(isnan(S2_S3_11)) = 0;

Deaths_S211 = Deaths_S211 / sum(Deaths_S211);
Deaths_S211(isnan(Deaths_S211)) = 0;

[w_S2_11, wd_S2_11, r_S211] = Fun.deconv_MC(S1_S2_11, S2_S3_11, Deaths_S211, ...
                                         alpha, beta);

        % S3 Stage

S2_S3_11 = S2_S3_11 / sum(S2_S3_11);
S2_S3_11(isnan(S2_S3_11)) = 0;

S3_S4_11 = S3_S4_11 / sum(S3_S4_11);
S3_S4_11(isnan(S3_S4_11)) = 0;

Deaths_S311 = Deaths_S311 / sum(Deaths_S311);
Deaths_S311(isnan(Deaths_S311)) = 0;

[w_S3_11, wd_S3_11, r_S311] = Fun.deconv_MC(S2_S3_11, S3_S4_11, Deaths_S311, ...
                                         alpha, beta);

        % S4 Stage

S3_S4_11 = S3_S4_11 / sum(S3_S4_11);
S3_S4_11(isnan(S3_S4_11)) = 0;

S4_L1_11 = S4_L1_11 / sum(S4_L1_11);
S4_L1_11(isnan(S4_L1_11)) = 0;

Deaths_S411 = Deaths_S411 / sum(Deaths_S411);
Deaths_S411(isnan(Deaths_S411)) = 0;

[w_S4_11, wd_S4_11, r_S411] = Fun.deconv_MC(S3_S4_11, S4_L1_11, Deaths_S411, ...
                                         alpha, beta);


%% DEFINITION OF TEMPERATURES AND STAGES

% Define temperatures
ExpNumber = {'1' '2' '3' '4' '5' '6' '7' '8' '9' '10' '11'};

% Define names for the variables
StageName = {'S1_' 'S2_' 'S3_' 'S4_' 'L1_'};


%% LIFE TABLES STATISTICS 

    % From simulated impulse responses

for i = 1:length(ExpNumber)

    % First egg stage

eval(['Average_S1_' ExpNumber{i} ' = Fun.average(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} ');'])
eval(['StDev_S1_' ExpNumber{i} ' = Fun.stDev(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} '(1,1));'])
eval(['Mode_S1_' ExpNumber{i} ' = Fun.mode_val(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} ');'])
eval(['Median_S1_' ExpNumber{i} ' = Fun.median_val(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} '(1,1));'])
eval(['Kurtosis_S1_' ExpNumber{i} ' = Fun.kurt(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} '(1,1));'])
eval(['Skewness_S1_' ExpNumber{i} ' = Fun.skew(w_S1_' ExpNumber{i} ...
      ', N_' ExpNumber{i} '(1,1));'])

    % Other egg stages

for j = 3:length(StageName)
    eval(['Average_' StageName{j-1} ExpNumber{i} ' = Fun.average(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
    eval(['StDev_' StageName{j-1} ExpNumber{i} ' = Fun.stDev(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
    eval(['Mode_' StageName{j-1} ExpNumber{i} ' = Fun.mode_val(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
    eval(['Median_' StageName{j-1} ExpNumber{i} ' = Fun.median_val(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
    eval(['Kurtosis_' StageName{j-1} ExpNumber{i} ' = Fun.kurt(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
    eval(['Skewness_' StageName{j-1} ExpNumber{i} ' = Fun.skew(w_' ...
          StageName{j-1} ExpNumber{i} ', N_' ExpNumber{i} '(1,1));'])
end
end


%% Plot data

% Run the script 'Plots.m'

run("PlotResults.m");


%% End timer

toc

