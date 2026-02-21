function [Error] = ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)

  # Initially, all terms (θ1 ... θn) are zero;
  # Add a column of 1s to the matrix (intercept column)
  FeatureMatrix = [ones(size(FeatureMatrix, 1), 1), FeatureMatrix];

  m = size(FeatureMatrix, 1); # no. of input samples

  # Compose θ0(x)
  h_theta = FeatureMatrix * Theta;

  # Calculate first sum
  sigma_sum = sum((h_theta - Y) .^ 2);

  # Calculate ridge term
  ridge_term = sum((Theta(1:end)) .^ 2);

  # Calculate cost function (L2 regularization)
  Error = ((1 / (2 * m)) * sigma_sum) + (lambda * ridge_term);

endfunction
