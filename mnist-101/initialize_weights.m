function [matrix] = initialize_weights(L_prev, L_next)
  # Init ϵ0 value
  eps = sqrt(6) / (L_prev + L_next);

  # Calculate the matrix with random elements in the interval (-ϵ, +ϵ)
  # First, generate numbers between (0, 1)
  # Then, multiply by 2 and epsilon to get the interval (0, 2*ϵ)
  # Subtract epsilon to reach the desired interval (-ϵ, ϵ)
  matrix = rand(L_next, L_prev + 1) * 2 * eps - eps;

endfunction
