function [Y, InitialMatrix] = parse_data_set_file(file_path)
  # Open file from the given path
  fid = fopen(file_path, 'r');

  # Read no. of rows (m) and columns (n) from the file
  m = fscanf(fid, '%d', 1);
  n = fscanf(fid, '%d', 1);

  # Init variables
  Y = zeros(m, 1);
  InitialMatrix = cell(m, n);

  goto_next_line = strsplit(fgetl(fid)); # next line

  # Read the m * n elements, with the format corresponding to the requirements
  # Y represents the first column; InitialMatrix the remaining submatrix
  for i = 1:m
    x_cells = strsplit(fgetl(fid));
    Y(i) =  str2num(x_cells{1});

    for j = 2:n+1
      InitialMatrix{i, j - 1} = x_cells{j};
    endfor
  endfor

  fclose(fid);

endfunction
