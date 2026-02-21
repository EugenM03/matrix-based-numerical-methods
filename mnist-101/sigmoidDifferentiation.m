function diff_sigmoid = sigmoidDifferentiation(z)
    # Compute the derivative of the sigmoid activation function
    diff_sigmoid = sigmoid(z) .* (1 - sigmoid(z));

endfunction
