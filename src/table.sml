datatype expr
  = And of expr * expr
  | Not of expr
  | Or of expr * expr
  | Var of string

fun combos 0 = [[]]
  | combos n =
      let
        val smaller = combos (n - 1)
      in
        (map (fn xs => true :: xs) smaller) @
        (map (fn xs => false :: xs) smaller)
      end

fun lookup x [] = false
  | lookup x ((name,value)::rest) =
      if x = name then value
      else lookup x rest

fun eval (Var x) env = lookup x env
  | eval (Not e) env = not (eval e env)
  | eval (And(e1,e2)) env = (eval e1 env) andalso (eval e2 env)
  | eval (Or(e1,e2)) env = (eval e1 env) orelse (eval e2 env)

fun pairup ([], []) = []
  | pairup (x::xs, v::vs) = (x,v) :: pairup(xs,vs)

fun boolStr true = "true"
  | boolStr false = "false"

fun table vars exp =
  let
    val combosList = combos (length vars)

    fun evalRow bools =
      let
        val env = pairup(vars, bools)
        val result = eval exp env
      in
        (env, result)
      end

    val rows = map evalRow combosList

    fun printRow (env, result) =
      let
        val vals = map (fn (_, v) => boolStr v) env
        val line = String.concatWith "  " (vals @ [boolStr result])
      in
        print (line ^ "\n")
      end
  in
    print (String.concatWith "  " (vars @ ["Result"]) ^ "\n");
    app printRow rows
  end