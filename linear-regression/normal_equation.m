function [Theta] = normal_equation(FeatureMatrix, Y, tol, iter)
  # Initially, the column vector Theta is null:
  # θ1 = 0, θ2 = 0, . . . , θn = 0.
  Theta = zeros(size(FeatureMatrix, 2) + 1, 1);
  
  # Add a column of 1s to the matrix (intercept column)
  X = [ones(size(FeatureMatrix, 1), 1) FeatureMatrix];

  # Solve system A * x = b, where
  # A = (X^T) * X ; x = Theta; b = X^T * Y
  A = FeatureMatrix' * FeatureMatrix;
  b = FeatureMatrix' * Y;

  # Check if A is positive definite; apply Sylvester's criterion
  n = size(A, 1);
  det_values = zeros(n, 1);
  for k = 1:n
    det_values(k) = det(A(1:k, 1:k));
    if (det_values(k) <= 0)
      return;
    endif
  endfor

  # Solve system A * x = b using the Conjugate Gradient method
  Theta(2:end) = conjugate_gradient(A, b, Theta(2:end), tol, iter);

  Theta(1) = 0; # θ0 = 0.

endfunction
