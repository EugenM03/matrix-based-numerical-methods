function [Y, InitialMatrix] = parse_csv_file(file_path)
  # Open file from the given path
  fid = fopen(file_path, 'r');

  # Read CSV data using textscan() (we have 'cell' type elements)
  csv_data = textscan(fid, '%s', 'Delimiter', '\n');

  # Skip CSV headers
  csv_headers = strsplit(csv_data{1}{1}, ',');
  csv_data = csv_data{1}(2:end);
  no_lin = numel(csv_data);
  no_col = numel(csv_headers);

  # Init variables
  InitialMatrix = cell(no_lin, no_col - 1);
  Y = zeros(no_lin, 1);

  # For each row, we fi nd a new value for vector Y;
  # For InitialMatrix, take the remaining columns from i-th row
  for i = 1:no_lin
    csv_row_data = strsplit(csv_data{i}, ',');
    Y(i) = str2num(csv_row_data{1});

    for j = 2:no_col
      InitialMatrix{i, j - 1} = csv_row_data{j};
    endfor
  endfor

  fclose(fid);

endfunction
