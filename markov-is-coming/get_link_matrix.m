function [Link] = get_link_matrix (Labyrinth)
  # First, find the no. of lines and columns from the given matrix
  no_lin = size(Labyrinth, 1);
  no_col = size(Labyrinth, 2);

  # Link matrix init
  size_link = no_lin * no_col + 2; # include WIN and LOSE (+ 2)
  Link = zeros(size_link, size_link);

  # Iterate through the matrix element by element; for each number,
  # depending on the its position, check for walls
  for i = 1:no_lin
    for j = 1:no_col

      # number-to-string function
      curr_elem_to_bin = dec2bin(Labyrinth(i, j), 4);

      # Extract bits (walls directions)
      north_wall = curr_elem_to_bin(1);
      south_wall = curr_elem_to_bin(2);
      east_wall = curr_elem_to_bin(3);
      west_wall = curr_elem_to_bin(4);

      # We use a variable (no_cases) to keep track of the number of
      # winning probabilities for a cell in the matrix;
      # Later, in another variable (prob_transition), we find the
      # final result for each transition probability of the element
      no_cases = 0;

      # Increment no_cases only if there is no wall
      # WIN/LOSE cases treated first
      if ((i == 1 && north_wall == '0') || (i == no_lin && south_wall == '0'))
        no_cases += 1; # WIN
      endif

      if ((j == 1 && west_wall == '0') || (j == no_col && east_wall == '0'))
        no_cases += 1; # LOSE
      endif

      if (i > 1 && north_wall == '0')
        no_cases += 1;
      endif

      if (i < no_lin && south_wall == '0')
        no_cases += 1;
      endif

      if (j < no_col && east_wall == '0')
        no_cases += 1;
      endif

      if (j > 1 && west_wall == '0')
        no_cases += 1;
      endif

      prob_transition = 1 / no_cases;

      # Modify by prob_transition (where applicable) at a relative position
      pos = no_col * (i - 1) + j;

      # Put the results in the link matrix similarly to the adjancency matrix
      if ((i == 1 && north_wall == '0') || (i == no_lin && south_wall == '0'))
        Link(pos, size_link - 1) = prob_transition;
      endif

      if ((j == 1 && west_wall == '0') || (j == no_col && east_wall == '0'))
        Link(pos, size_link) = prob_transition;
      endif

      if (i > 1 && north_wall == '0')
        Link(pos, pos - no_col) =  prob_transition;
      endif

      if (i < no_lin && south_wall == '0')
        Link(pos, pos + no_col) =  prob_transition;
      endif

      if (j < no_col && east_wall == '0')
        Link(pos, pos + 1) = prob_transition;
      endif

      if (j > 1 && west_wall == '0')
        Link(pos, pos - 1) =  prob_transition;
      endif

    endfor
  endfor

  # Complete link matrix with the remaining 1s
  for k = (size_link - 1):(size_link)
    Link(k, k) = 1;
  endfor

  # Keep matrix as a sparse matrix
  Link = sparse(Link);

endfunction
