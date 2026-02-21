function [G, c] = get_Jacobi_parameters (Link)
  # Read dimensions of link matrix
  no_lin = size(Link, 1);
  no_col = size(Link, 2);

  # Find iteration matrix G and iteration vector c, by extracting
  # the corresponding lines/columns from the link matrix
  G = Link(1:no_lin-2, 1:no_col-2);
  c = Link(1:no_lin-2, no_col - 1);

  # Keep matrix and vector as sparse ones
  G = sparse(G);
  c = sparse(c);

endfunction
