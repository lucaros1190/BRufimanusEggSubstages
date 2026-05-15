
% Functions.m: This file contains all the functions that support the
% calculations carried out by RunMe_deconv.m
%
% Created by Andres Cotorruelo and Luca Rossini on 15 September 2024
% Last update 26 May 2025


classdef Functions

    methods (Static) % Insert any function in between 'methods' and 'end' 


    %% DECONV_POS: This function computes a least-square deconvolution w 
    % such that u = w * v + r, and such that all the elements of w are 
    % positive. The outputs of the function is the estimated w and the 
    % residuals.
    %
    % Created by Andrés Cotorruelo on 15 September 2024
    % Last update 17 September 2023 by Luca Rossini


    function [w,r] = deconv_pos(u,v,tmin)


    % If tmin hasn't been given, consider it zero
    if ~exist('tmin', 'var'), tmin=0; end

    % Convert all vectors to column vectors and handle errors

    if ~isvector(u), error('The argument u must be a vector.');
    elseif ~isvector(v), error('The argument v must be a vector.'); end

    if isrow(u), u = u'; end
    if isrow(v), v = v'; end

    % WLOG call v to the longest vector and u to the shortest

    if length(v) < length(u)
        a = v;
        v = u;
        u = a;
        clear a;
    end

    opt = optimoptions(@quadprog, Display='none');

    % This can be solved with a classic Quadratic Programming of the form
    %
    % min w'*U'*U*w - 2*v'*U*w
    % s.t.
    % w>=0
    %
    % This happens because we have a quadratic cost function and linear 
    % constraints (the population dynamics / impulse response should be 
    % positive).

    l = length(v) - length(u) + 1;

    % The matrix U can be computed from the vector U. It has dimension (n_y,l)

    U = zeros(length(v),l);
    temp = u;
    temp(length(v))=0;

    for i = 1:l
        U(:,i) = circshift(temp,i-1);
        if i>1, U(1:i-1,i)=0; end
    end

    % Solve the Quadratic Programming

    w = quadprog(U' * U, -v' * U, [], [], [eye(tmin) zeros(tmin,l-tmin)], zeros(tmin,1), zeros(l,1), inf * ...
                 ones(l,1), [], opt);

    % Compute the residual
    r = conv(w,u) - v;
    end


    %% DECONV_MC: this function modifies the previous one accounting the 
    % mass conservation of the overall system
    %
    % Created by Andrés Cotorruelo on 15 September 2024
    % Last update 26 May 2025 by Luca Rossini

    function [w, wd, res] = deconv_MC(u, y, d, alpha, beta)
    
            % If d is null, creates a vector of zeroes

        if all(d == 0)
            d = zeros(size(y));
        end

            % Make sure inputs are column vectors
        
        if isrow(u), u = u'; end
        if isrow(y), y = y'; end
        if isrow(d), d = d'; end
    
            % Compensate the different length of the vectors:

        nmax = max([length(u), length(y), length(d)]);

        if length(u) < nmax
            u = [u; zeros(nmax - length(u), 1)];
        elseif length(u) > nmax
            u = u(1:nmax);  % It cuts to maintain the consistency
        end

        if length(y) < nmax
            y = [y; zeros(nmax - length(y), 1)];
        elseif length(y) > nmax
            y = y(1:nmax);
        end

        if length(d) < nmax
            d = [d; zeros(nmax - length(d), 1)];
        elseif length(d) > nmax
            d = d(1:nmax);
        end

        n = nmax;

            % Define kernel length
        
        l = n; 

            % Construct convolution matrix U
    
        U = zeros(n, l);
        temp = u;
    
        for i = 1:l
            U(:,i) = circshift(temp,i-1);
            if i > 1, U(1:i-1,i) = 0; end
        end

            % Build block matrices for the quadratic problem
            % Minimize: alpha * ||U*w - y||^2 + beta * ||U*wd - d||^2

        H = blkdiag(alpha * (U' * U), beta * (U' * U));  % 2l x 2l
        f = [-alpha * y' * U, -beta * d' * U]';           % 2l x 1

            % Positivity constraints
    
        A = -eye(2*l);
        b = zeros(2*l,1);

            % Sum-to-one constraint: sum(w) + sum(wd) = 1
    
        Aeq = [sum(u) * ones(1,l), sum(u) * ones(1,l)];
        beq = sum(y+d);
    
            % Solve with quadprog

        opt = optimoptions(@quadprog, Display='none');
        sol = quadprog(H, f, A, b, Aeq, beq, [], [], [], opt);
        
            % Extract w and wd
        
        w = sol(1:l);
        wd = sol(l+1:end);

            % Residuals
    
        yhat = U * w;
        dhat = U * wd;
        res = struct();
        res.yhat = yhat;
        res.dhat = dhat;
        res.cost = alpha * norm(y - yhat)^2 + beta * norm(d - dhat)^2;
    end


    %% ZEROTRIMMER: it trims the extra zeroes on the tail of the data and 
    % ensures that development and mortality have the same length
    %
    % Created by Luca Rossini on 26 May 2025

    function [Dev_Trim, Mort_Trim] = zerotrimmer(Dev, Mort)

        A = Mort(:,1);
        B = Dev;

        lastNonZeroA = find(A, 1, 'last');
        lastNonZeroB = find(B, 1, 'last');

        if isempty(lastNonZeroA)
            lastNonZeroA = length(B);  
        end

        if isempty(lastNonZeroB)
            lastNonZeroB = length(B);
        end

        maxLength = max(lastNonZeroA, lastNonZeroB);
        
        A_trimmed = A(1:maxLength);
        B_trimmed = B(1:maxLength-1); % The -1 was inserted because of an 
                                      % error with experiment 9

        if size(A_trimmed,1) < maxLength
            A_trimmed(end+1:maxLength, :) = 0;
        end

        if size(B_trimmed,1) < maxLength
            B_trimmed(end+1:maxLength, :) = 0;
        end

        Mort_Trim = A_trimmed;
        Dev_Trim = B_trimmed;

    end


    %% AVERAGE: Compute the average from the experimental and/or the 
    % estimated impulse reponses. You don't need to provide as input the x, 
    % as it will be calculated automatically from the y values of the 
    % histogram you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function Avg = average(y, N)

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = y * N;

        % Calculation of the mean value: note that the impulse response,
        % either the experimental or the simulated one, is a column vector.
        % You need to transpose it, if not you will obtain something
        % nonsense ;)
      
    Avg = sum(x .* y') / sum(y');

    end


    %% STDEV: Compute the standard deviation from the experimental and/or 
    % the estimated impulse reponses. You don't need to provide as input 
    % the x, as it will be calculated automatically from the y values of 
    % the histogram you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function StDev = stDev(y, N)

        % We are going to recall other functions of this file

        F = Functions;

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = y * N;

        % Calculation of the standard deviation: note that the impulse 
        % response, either the experimental or the simulated one, is a 
        % column vector. You need to transpose it, if not you will obtain 
        % something nonsense ;)
      
        % First you need the variance:
    Var = sum(y' .* (x - F.average(y, N)).^2) / sum(y');

        % Now, you compute the standard deviation:
    StDev = sqrt(Var);

    end


    %% MODE: Compute the mode from the experimental and/or the estimated 
    % impulse reponses. You don't need to provide as input the x, as it 
    % will be calculated automatically from the y values of the histogram 
    % you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function Mode = mode_val(y, N)

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = round(y * N);

        % Compute the expanded values

    ExpVal = repelem(x, y');
    
        % Compute the mode

    Mode = mode(ExpVal);
      
    end


    %% MEDIAN: Compute the median from the experimental and/or the 
    % estimated impulse reponses. You don't need to provide as input the x,
    % as it will be calculated automatically from the y values of the 
    % histogram you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function Median = median_val(y, N)

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = round(y * N);

        % Compute the expanded values

    ExpVal = repelem(x, y');
    
        % Compute the mode

    Median = median(ExpVal);
      
    end


    %% SKEW: Compute the skewness from the experimental and/or the 
    % estimated impulse reponses. You don't need to provide as input 
    % the x, as it will be calculated automatically from the y values of 
    % the histogram you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function Skew = skew(y, N)

        % We are going to recall other functions of this file

        F = Functions;

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = y * N;

        % Calculation of the skewness: note that the impulse response, 
        % either the experimental or the simulated one, is a column vector.
        % You need to transpose it, if not you will obtain 
        % something nonsense ;)
      
    Skew = sum(y' .* (x - F.average(y, N)).^3) / (sum(y') * F.stDev(y, N)^3);
      
    end


    %% KURT: Compute the kurtosis from the experimental and/or the 
    % estimated impulse reponses. You don't need to provide as input 
    % the x, as it will be calculated automatically from the y values of 
    % the histogram you provide!
    %
    % Created by Luca Rossini on 2 October 2024

    function Kurt = kurt(y, N)

        % We are going to recall other functions of this file

        F = Functions;

        % Calculation of the x values

    x = linspace(1, length(y), length(y));

        % Transform y in integers

    y = y * N;

        % Calculation of the skewness: note that the impulse response, 
        % either the experimental or the simulated one, is a column vector.
        % You need to transpose it, if not you will obtain 
        % something nonsense ;)
      
    Kurt = (sum(y' .* (x - F.average(y, N)).^4) / sum(y')) / ...
           (F.stDev(y, N)^4) - 3;
      
    end

    end
    end