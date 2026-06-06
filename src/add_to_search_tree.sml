datatype 'a tree =
    Empty   
  | Node of 'a * 'a tree * 'a tree;

fun add_to_search_tree tree value =
    case tree of
        Empty => Node(value, Empty, Empty)
      | Node(v, L, R) =>
        if value < v then Node(v, add_to_search_tree L value, R)
        else Node(v, L, add_to_search_tree R value)

