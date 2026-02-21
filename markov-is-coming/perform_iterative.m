function [x, err, steps] = perform_iterative(G, c, x0, tol, max_steps)
    # Read iteration matrix G size
    size_G = size(G, 1);

    # Start at initial aproximation given as parameter
    x = x0;

    # Initialize error and steps count
    err = tol;
    steps = 0;

    # Jacobi algorithm - apply until we reach a lower error than the
    # given tolerance or we exceed the maximum allowed steps
    for curr_step = 1:max_steps
      if (err < tol)
        steps = curr_step - 1;
        return;
      endif

      # Jacobi method - keep the current x value (for current error) and update
      # the new x according to formula
      x_old = x;
      x = G * x + c;

      # Calculate new error
      err = norm(x - x_old);
    endfor

endfunction
