function [X_train, y_train, X_test, y_test] = split_dataset(X, y, percent)

  # Calculate no. of examples in the training set
  # (rounding to ensure it's a number)
  m = size(X, 1);
  n_train = round(m * percent);
  
  # Shuffle examples
  shuffled_indices = randperm(m);
  
  # Split the dataset into training and test sets based on the given percentage
  train_indices = shuffled_indices(1:n_train);
  test_indices = shuffled_indices(n_train+1:end);

  X_train = X(train_indices, :);
  y_train = y(train_indices, :);
  X_test = X(test_indices, :);
  y_test = y(test_indices, :);

endfunction
