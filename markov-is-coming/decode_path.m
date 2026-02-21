function [decoded_path] = decode_path (path, lines, cols)
    # line-column pairs vector init
    decoded_path = zeros(length(path) - 1, 2);

    # For each element, add the corresponding line and column to the vector;
    # last element of path (WIN state) not included
    for i = 1:length(path)-1
      decoded_path(i, 1) = floor((path(i) - 1) / cols) + 1;
      decoded_path(i, 2) = mod((path(i) - 1), cols) + 1;
    endfor

endfunction
