function [X, y] = load_dataset(path)
  # Open file from the given path
  dataset = load(path);

  # Extract the data and labels from the loaded dataset
  X = dataset.X;
  y = dataset.y;

endfunction
