function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
  # Initially, the column vector Theta is null:
  # θ1 = 0, θ2 = 0, . . . , θn = 0.
  Theta = zeros(n + 1, 1); 

  # Add a column of 1s to the matrix (intercept column)
  FeatureMatrix = [ones(m, 1) FeatureMatrix];

  # Apply the Gradient Descent technique
  for k = 1:iter
    Theta_prev = Theta;
    for j = 2:n+1
      delta_J = 0;

      # Compose θ0(x)
      h_theta = FeatureMatrix * Theta_prev;

      # Find ∂J/∂θ_j(θ)
      delta_J = sum((h_theta - Y) .* FeatureMatrix(:, j));
      delta_J  = (1 / m) * delta_J;

      # Update Theta column vector
      Theta(j, 1) = Theta_prev(j, 1) - alpha * delta_J;
    endfor
  endfor

  Theta(1) = 0;

endfunction
