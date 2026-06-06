fun insert_at new 0 list  = new :: list
 |  insert_at new index (head::tail) = head :: insert_at new (index - 1) tail

fun insert_none_at index list = insert_at "None" index list