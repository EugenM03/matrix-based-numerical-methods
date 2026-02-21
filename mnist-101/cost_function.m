function [J, grad] = cost_function(params, X, y, lambda, ...
                   input_layer_size, hidden_layer_size, ...
                   output_layer_size)
  # Get Theta1 and Theta2 from parms
  # Build the matrices for the linear transformations, using reshape()
  start_index = 1;
  end_index = hidden_layer_size * (input_layer_size + 1);
  Theta1 = reshape(params(start_index:end_index), ...
                   hidden_layer_size, (input_layer_size + 1));

  start_index = end_index + 1;
  end_index = length(params);
  Theta2 = reshape(params(start_index:end_index), ...
                   output_layer_size, (hidden_layer_size + 1));


  # Apply Forward Propagation
  m = size(X, 1);
  a_1 = [ones(m, 1) X];
  z_2 = a_1 * Theta1';
  a_2 = [ones(m, 1) sigmoid(z_2)];
  z_3 = a_2 * Theta2';
  a_3 = sigmoid(z_3);

  # Calculate cost function for the current value of the parameters
  J = 0;
  for k = 1:output_layer_size
    y_k = (y == k);
    J = J + sum((-y_k .* log(a_3(:, k))) - ((1 - y_k) .* log(1 - a_3(:, k))));
  endfor
  J = (1 / m) * J;

  # Calculate the regularization term for the cost function, and add it to J
  reg_term = sum(sum(Theta1(:, 2:end) .^ 2)) + sum(sum(Theta2(:, 2:end) .^ 2));
  reg_term = (lambda / (2 * m)) * reg_term;

  J = J + reg_term;

  # Apply Backpropagation
  y_i = (y == 1:output_layer_size);
  d_3 = a_3 - y_i;
  d_2 = (d_3 * Theta2(:,2:end)) .* sigmoidDifferentiation(z_2);
  Delta1 = d_2' * a_1;
  Delta2 = d_3' * a_2;

  # Compute the regularization terms
  reg_term1 = [zeros(hidden_layer_size, 1) Theta1(:,2:end)];
  reg_term1 = (lambda / m) * reg_term1;
 
  reg_term2 = [zeros(output_layer_size, 1) Theta2(:,2:end)];
  reg_term2 = (lambda / m) * reg_term2;

  # Compute gradients
  Theta1_grad = (1 / m) * Delta1 + reg_term1;
  Theta2_grad = (1 / m) * Delta2 + reg_term2;

  # Unroll the matrices in which we calculated the gradients; use vertcat()
  grad = vertcat(Theta1_grad(:), Theta2_grad(:));

endfunction
