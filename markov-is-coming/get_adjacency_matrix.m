function [Adj] = get_adjacency_matrix (Labyrinth)
  # First, find the no. of lines and columns from the given matrix
  no_lin = size(Labyrinth, 1);
  no_col = size(Labyrinth, 2);

  # Adjancecy matrix init
  size_adj = no_lin * no_col + 2; # include WIN and LOSE
  Adj = zeros(size_adj, size_adj);

  # Iterate through the matrix element by element; for each number,
  # depending on the its position, check for walls
  for i = 1:no_lin
    for j = 1:no_col
      # Modify by +1 (where applicable) at a relative position
      pos = no_col * (i - 1) + j;

      # number-to-string function
      curr_elem_to_bin = dec2bin(Labyrinth(i, j), 4);

      # Extract bits (walls directions)
      north_wall = curr_elem_to_bin(1);
      south_wall = curr_elem_to_bin(2);
      east_wall = curr_elem_to_bin(3);
      west_wall = curr_elem_to_bin(4);

      # WIN and LOSE cases first
      if ((i == 1 && north_wall == '0') || (i == no_lin && south_wall == '0'))
        Adj(pos, size_adj - 1) = 1;
      endif

      if ((j == 1 && west_wall == '0') || (j == no_col && east_wall == '0'))
        Adj(pos, size_adj) = 1;
      endif

      # if the wall is missing, add 1 in adjancency matrix
      if (i > 1 && north_wall == '0')
        Adj(pos, pos - no_col) = 1;
      endif

      if (i < no_lin && south_wall == '0')
        Adj(pos, pos + no_col) = 1;
      endif

      if (j < no_col && east_wall == '0')
        Adj(pos, pos + 1) = 1;
      endif

      if (j > 1 && west_wall == '0')
        Adj(pos, pos - 1) = 1;
      endif

    endfor
  endfor

  # Complete the adjacency matrix with the remaining 1s
  for k = (size_adj - 1):(size_adj)
    Adj(k, k) = 1;
  endfor

  # Keep matrix as a sparse matrix
  Adj = sparse(Adj);

endfunction
