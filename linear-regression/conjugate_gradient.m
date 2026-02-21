function [x] = conjugate_gradient(A, b, x_0, tol, max_iter)
  # Implement Gradient Conjugate Method
  r = b - A * x_0;
  v = r;
  x = x_0;
  tol_squared = tol^2;
  k = 1;

  while ((k <= max_iter) && ((r' * r) > tol_squared))
    t_k = (r' * r) / (v' * A * v);
    x += t_k * v;

    r_prev = r; # store previous r to compute s_k
    r -= t_k * A * v;
    s_k = (r' * r) / (r_prev' * r_prev);

    v = r + s_k * v;
    k += 1;
  endwhile

endfunction

