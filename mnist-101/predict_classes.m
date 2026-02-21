function [classes] = predict_classes(X, weights, ...
                  input_layer_size, hidden_layer_size, ...
                  output_layer_size)
  # Determine Theta1 and Theta2 from the parameter (weights);
  # Build the matrices for the linear transformations using reshape()
  # Extract the weights for the two layers from the (weights) vector
  start_index = 1;
  end_index = hidden_layer_size * (input_layer_size + 1);
  Theta1 = reshape(weights(start_index:end_index), ...
                   hidden_layer_size, (input_layer_size + 1));

  start_index = end_index + 1;
  end_index = length(weights);
  Theta2 = reshape(weights(start_index:end_index), ...
                   output_layer_size, (hidden_layer_size + 1));

  # Apply Forward Propagation for the examples in the test set
  m = size(X, 1);
  a_1 = [ones(m, 1) X];
  z_2 = a_1 * Theta1';
  a_2 = [ones(m, 1) sigmoid(z_2)];
  z_3 = a_2 * Theta2';
  a_3 = sigmoid(z_3);

  # Find the indices of the maximum values on each row of a_3,
  # returning them as vectors
  [max_terms, classes] = max(a_3, [], 2);

endfunction
