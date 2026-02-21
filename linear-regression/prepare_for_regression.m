function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
  # Get dimensions of InitialMatrix and prepare FeatureMatrix
  no_lin = size(InitialMatrix, 1);
  no_col = size(InitialMatrix, 2);
  FeatureMatrix = zeros(no_lin, no_col + 1);

  last_furnish = 0; # last position where '(un/semi-)furnished' was found

  # For each InitialMatrix cell, update corresponding FeatureMatrix value
  for i = 1:no_lin
    j = 1;
    while (j <= no_col) # update j where needed
      curr_elem = InitialMatrix{i, j};

      switch curr_elem
        case 'yes'
          FeatureMatrix(i, j) = 1;
        case 'no'
          FeatureMatrix(i, j) = 0;

        # For "furnished" cases, go to next column
        case 'semi-furnished'
          FeatureMatrix(i, j) = 1;
          FeatureMatrix(i, j + 1) = 0;
          last_furnish = j;
          j += 1;
        case 'unfurnished'
          FeatureMatrix(i, j) = 0;
          FeatureMatrix(i, j + 1) = 1;
          last_furnish = j;
          j += 1;
        case 'furnished'
          FeatureMatrix(i, j) = 0;
          FeatureMatrix(i, j + 1) = 0;
          last_furnish = j;
          j += 1;

        otherwise
          FeatureMatrix(i, j) = str2num(InitialMatrix{i, j});
      endswitch

      # Check if we have a word on the penultimate position
      if (j == no_col && last_furnish == j - 1)
        FeatureMatrix(i, j + 1) = str2num(InitialMatrix{i, j});
      endif

    j += 1;
    endwhile
  endfor

endfunction
