clc;
clearvars;
close all;
format long;

%{
expecting frequency-time data (samples x 2)
probably converting (samples x 2) data into (frequency values x 1) input data
input data would be compared to database of Raagas similar to INPUT
%}

INPUT = randi([0,1], 10, 2);             % sample input data (not expected format)
[rows, columns] = size(INPUT);

%{
h_f = @(x)[mod(x, 67), mod(x, 463), mod(x, 997), mod(x, 353), mod(x, 709), mod(x, 107), ...
    mod(x, 719), mod(x, 941), mod(x, 79), mod(x, 137), mod(x, 811), mod(x, 211), ...
    mod(x, 947), mod(x, 761), mod(x, 103), mod(x, 37), mod(x, 269), mod(x, 373), ...
    mod(x, 449), mod(x, 701), mod(x, 661), mod(x, 967), mod(x, 31), mod(x, 331), ...
    mod(x, 139), mod(x, 773), mod(x, 109), mod(x, 839), mod(x, 47), mod(x, 557)];                                   % hashing functions
%}

h_f = @(x)[mod(x, 5), mod((2*x+1), 5), mod((3*x-1), 7), mod((4*x+1), 11), mod((5*x+1), 13)];

h_n = numel(h_f(0));                        % number of hashing functions
SIG = ones(h_n, columns).*inf;              % signature matrix


for r = 1 : rows
    
    h_v = h_f(r);                           % computing hashing functions for each row

    for c = 1 : columns
        if INPUT(r, c) == 1
            for h = 1 : h_n
                if h_v(h) < SIG(h, c)
                    SIG(h, c) = h_v(h);     % updates signature matrix with hashing value
                end
            end
        end
    end

end

combn = nchoosek(1:size(SIG, 2), 2);        % list of possible combinations of columns in signature matrix
SIM = zeros(1, size(combn, 1));             % similarity vector

for comb = 1 : size(combn, 1)
    cmpr = combn(comb, :);
    idx = SIG(:, cmpr(1)) == SIG(:, cmpr(2));
    SIM(comb) = numel(find(idx == 1));
end

SIM = SIM/h_n;                              % normalised similarity of each column with every other column