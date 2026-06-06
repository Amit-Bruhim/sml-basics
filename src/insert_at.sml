fun insert_at new 0 list  = new :: list
 |  insert_at new index (head::tail) = head :: insert_at new (index - 1) tail