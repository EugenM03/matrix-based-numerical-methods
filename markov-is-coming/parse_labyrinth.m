function [Labyrinth] = parse_labyrinth(file_path)
  # Open the file from the given path
  fid = fopen(file_path, 'r');

  # Read no. of rows (m) and columns (n) from the file
  m = fscanf(fid, '%d', 1);
  n = fscanf(fid, '%d', 1);

  # Read matrix itself
  Labyrinth = fscanf(fid, '%d', [n m])';

  # Close the file
  fclose(fid);

endfunction
