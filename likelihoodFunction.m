function [l, grad] = likelihoodFunction(beta, X, y)
%LIKELIHOODFUNCTION Computes log likelihood using beta as the parameter 
%   for logistic regression and the gradient of the log likelihood function
%   w.r.t. to the parameters.

% You need to return the following variables correctly 
l = 0; 
grad = zeros(size(beta)); 

% ====================== YOUR CODE HERE =====================
% Instructions: Compute the log-likelihood (l) of a particular choice of beta
%               averaged over all training examples, i.e., l = 1/num_train * (...) 
%               Compute the partial derivatives and set grad to the partial
%               derivatives of the log-likelihood function w.r.t. each 
%               parameter in beta
%
% Note: grad should have the same dimensions as beta
%
num_train = size(X,1);
h = sigmoid(X * beta);
epsilon = 1e-15;
h = min(max(h, epsilon), 1 - epsilon);
l = (1/ num_train) * sum(y .* log(h) + (1 - y) .* log(1 - h));
grad = (1 / num_train) * (X' * (y - h));





% =============================================================

end
