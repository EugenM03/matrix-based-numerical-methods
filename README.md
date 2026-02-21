
**&copy;** Munteanu Eugen 315CA 2023

# Matrix-Based Numerical Methods

This repository contains a collection of algorithms implemented in **GNU Octave** focused on matrix processing, predictive analysis, and machine learning. The project is divided into three major tasks: robotic navigation using Markov Chains, predictive modeling using Linear Regression, and image classification using a custom Neural Network.

&nbsp;

## Task 1 - Markov is Coming...

This task involves simulating a robot's escape from a maze. The maze is modeled as a **Markov Chain**, where each cell represents a state, and the boundaries represent **WIN** (upper/lower edges) or **LOSE** (left/right edges) states.

### Implementation Details

* `parse_labyrinth(file_path)`: Reads the maze dimensions and the encoded matrix from a text file using `fopen` and `fscanf`.
* `get_adjacency_matrix(Labyrinth)`: Constructs the adjacency matrix of the graph. For each cell, it analyzes the encoded bitmask to identify possible transitions to neighboring cells. The result is stored as a **Sparse Matrix**.
* `get_link_matrix(Labyrinth)`: Extends the adjacency matrix by replacing 1s with transition probabilities, representing the stochastic matrix of the Markov Chain.
* `get_Jacobi_parameters(Link)`: Extracts the iteration matrix `G` and the iteration vector `c` from the Link matrix.
* `perform_iterative(G, c, x0, tol, max_steps)`: Applies the **Jacobi Iterative Method** ($x = G \cdot x + c$) to determine win probabilities, ensuring convergence within a given tolerance.
* `decode_path(path, lines, cols)`: Converts numerical state indices back into line-column pairs based on the maze dimensions.

### Pathfinding: Heuristic Greedy
The greedy search prioritizes neighbors with the highest probability of winning as determined by the Jacobi method.

**Pseudocode:**
```text
1: procedure heuristic_greedy(start_position, probabilities, adjacency_matrix)
2:    path ← [start_position]
3:    visited[start_position] ← True
4:    while path is not empty do
5:        position ← last element of the path vector
6:        if position is the WIN state then
7:            return path
8:        if position has no unvisited neighbours then
9:            erase position from the end of the path
10:       else
11:           neigh ← the unvisited neighbour with greatest probability to reach WIN
12:           visited[neigh] ← True
13:           path ← [path, neigh]
14:    return path
```
&nbsp;

## Task 2 - Linear Regression

This task focuses on building a Multiple Linear Regression model to predict real estate prices.

### Implementation details

* `parse_data_set_file(file_path)`: Parses training data using `cell`, `strsplit`, and `str2num` to handle mixed data types.
* `prepare_for_regression(InitialMatrix)`: Prepares the feature matrix by converting categorical data ('yes'/'no') into binary values and decomposing multi-state features (e.g., 'furnished') into separate binary predictors.
* `linear_regression_cost_function(Theta, Y, FeatureMatrix)`: Computes the Mean Squared Error (MSE) cost, adding an intercept column to the feature matrix.
* `gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)`: Optimizes weights ($\Theta$) iteratively using the gradient of the cost function.
* `normal_equation(FeaturesMatrix, Y, tol, iter)`: Solves the normal equation $(X^T X)\Theta = X^T Y$ using the **Conjugate Gradient Method**. It verifies if the matrix $A = X^T X$ is positive definite using **Sylvester's Criterion** (checking principal minors).
* `lasso_regression_cost_function(Theta, Y, FeatureMatrix, lambda)` &  
`ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)`: Implements **L1 (Lasso)** and **L2 (Ridge)** regularization to prevent overfitting.

&nbsp;

## Task 3 - MNIST 101

Implements a **fully-connected Neural Network** to classify handwritten digits (0-9) from the MNIST dataset.

### Implementation details

* `load_dataset(path)`: Loads `.mat` files containing the feature matrix `X` and the label vector `y`.
* `split_dataset(X, y, percent)`: Shuffles and partitions the data into training and testing sets.
* `initialize_weights(L_prev, L_next)`: Prevents the [Vanishing Gradient Problem](<https://en.wikipedia.org/wiki/Vanishing_gradient_problem>) by using random initialization within the interval $(-\epsilon, \epsilon)$, where $\epsilon = \frac{\sqrt{6}}{\sqrt{L_{prev} + L_{next}}}$.
* `cost_function(...)`: Implements **Forward Propagation** to compute activations and **Backpropagation** to calculate gradients using cross-entropy loss.
* `predict_classes(...)`: Returns the class index with the highest probability for test data.

&nbsp;

## Resources & Feedback

Resources:

* [GNU Octave Documentation](https://docs.octave.org/latest/)
* [Octave Forge](https://octave.sourceforge.io/docs.php)
* Theoretical support: Provided course materials on [Numerical Methods](https://curs.upb.ro/2022/mod/folder/view.php?id=168734)

Feedback:

* Bonus System: The project offered a generous bonus, the total score being up to 130 points.

* Technical Support: Forum discussions and frequent checker updates were instrumental in resolving technical issues regarding `normal_equation.m` and VMChecker.
