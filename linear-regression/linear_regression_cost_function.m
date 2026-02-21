function [Error] = linear_regression_cost_function(Theta, Y, FeatureMatrix)
  # we consider θ0 to be 0
  # add a column of 1s to the matrix (intercept column)
  FeatureMatrix = [ones(size(FeatureMatrix, 1), 1) FeatureMatrix];

  # Compose θ0(x)
  h_theta = FeatureMatrix * Theta;

  # Calculate the cost function Error (J(θ)), as in the formula
  m = length(Y);
  sigma_sum = 0;
  for i = 1:m
    sigma_sum += ((h_theta(i) - Y(i)) .^ 2);
  endfor

  Error = (1 / (2 * m)) * sigma_sum;

endfunction
