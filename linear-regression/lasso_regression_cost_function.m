function [Error] = lasso_regression_cost_function(Theta, Y, FeatureMatrix, lambda)

  # Initially, all terms (θ1 ... θn) are zero;
  # Add a column of 1s to the matrix (intercept column)
  FeatureMatrix = [ones(size(FeatureMatrix, 1), 1), FeatureMatrix];

  m = size(FeatureMatrix, 1); # no. of input samples

  # Compose θ0(x)
  h_theta = FeatureMatrix * Theta;

  # Calculate first sum
  sigma_sum = sum((Y - h_theta) .^ 2);

  # Calculate L1 norm
  norm_theta = sum(abs(Theta));

  # Calculate cost function (L1 regularization)
  Error = ((1 / m) * sigma_sum) + (lambda * norm_theta);

endfunction
