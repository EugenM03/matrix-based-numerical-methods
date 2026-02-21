function [path] = heuristic_greedy (start_position, probabilities, Adj)
  # Following the given pseudocode, init variables
  path = [start_position];

  visited = false(1, size(probabilities, 1));
  visited(start_position) = true;

  while (!isempty(path))
    # last element from path vector
    position = path(length(path));

    if (probabilities(position) == max(probabilities))
       # if we reached the WIN state, we return the pathvector
       path = path';
       return;
    endif

    # Search for unvisited neighbours for the current position
    unvisited_indexes = find(!visited);
    neighbours = intersect(find(Adj(position, :)), unvisited_indexes);

    # If there are no such neighbours, backtrack by removing the last element
    if (isempty(neighbours))
      path = [path - 1];
    else
      # Find unvisited neighbour with the maximum probability of reaching WIN
      [max_prob, max_prob_index] = max(probabilities(neighbours));
      neigh = neighbours(max_prob_index);
      visited(neigh) = true;
      path = [path, neigh];
    endif

  endwhile
  path = []; # no WIN path found

endfunction
