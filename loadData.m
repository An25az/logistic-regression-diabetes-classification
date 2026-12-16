function [X_train, y_train, X_test, y_test] = loadData()
%   LOADDATA imports data downloaded from 
%   http://networkrepository.com/pima-indians-diabetes.php
%   and splits the dataset into two sets: training set and testing set
%

 % ====================== YOUR CODE HERE ======================
    % Instructions: Import spreadsheets data, extract the first
    % 8 columns and store them as X. Extract the last column and 
    % store it as y. 
    %
    % Randomly pick 70% of the data examples as the training set and the 
    % the rest as the testing set
    %
    % Hint: You might find the 'readtable' and 'table2array' functions useful.
    %
rng(0);
data = readtable('pima-indians-diabetes.csv',...
    'ReadVariableNames', false);
data = table2array(data);

X = data(:, 1:8);
y = data(:, 9);
num_examples = size(X, 1);
num_train = round(0.70 * num_examples);
random_indicies = randperm(num_examples);
trainIndices = random_indicies(1:num_train);
testIndices = random_indicies(num_train + 1:end);

X_train = X(trainIndices, :);
y_train = y(trainIndices, :);
X_test = X(testIndices, :);
y_test = y(testIndices, :);
    
    
    


% ============================================================
end