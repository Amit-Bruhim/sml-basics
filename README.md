![Banner](images/banner.png)

![SML](https://img.shields.io/badge/language-Standard%20ML-blue)

# sml-basics
💻 Standard ML (SML) programs implementing list manipulation, binary search tree algorithms, and boolean truth table generators

## Table of Contents  

1. [About](#about)  
2. [Features](#features)  
3. [Requirements](#requirements)  
4. [Installation](#installation)  
5. [Usage](#usage)  

---

## About  

SML Basics is a functional programming project focused on solving classical computational problems in Standard ML. By utilizing the Functional Programming paradigm, the project emphasizes recursion, algebraic data types, and immutable data structures, showcasing the elegance and power of SML.

---

## Features  

- **Binary Search Tree** – Inserting values into a binary search tree while preserving the BST property.
- **List Insertion** – Inserting an element into a list at a specific index position.
- **Insert "None"** – Inserting the string `"None"` into a list at a given index.
- **Truth Tables** – Automated generation of truth tables for boolean expressions with variables, `And`, `Or`, and `Not` operators.

---

## Requirements

- **SML/NJ** (or another Standard ML implementation) – The project is designed and tested on the SML/NJ environment (version 110 or higher recommended).
- **Git** – Required for cloning the repository to your local machine.

---

## Installation

Follow these steps to set up the project locally:

---

### 1. Clone the repository
```bash
git clone https://github.com/Amit-Bruhim/sml-basics.git
```
### 2. Navigate into the project folder
```bash
cd sml-basics
```

### 3. Load the project
Start the SML interpreter and load all project modules at once:
```bash
sml
```
Then, inside the SML REPL:
```sml
use "src/load_all.sml";
```

---

## Usage  

After loading the project with `use "src/load_all.sml";`, the interpreter will stay open, allowing you to evaluate expressions. Simply type the expression and end it with a semicolon (`;`).

---

### 1. Binary Search Tree
To insert a value into a binary search tree, use `add_to_search_tree(tree, value)`.  
![Add to Search Tree Example](images/add_to_search_tree_example.png)

### 2. Insert at Index
To insert an element at a specific position in a list, use `insert_at(new, index, list)`.  
![Insert At Example](images/insert_at_example.png)

### 3. Insert "None" at Index
To insert the string `"None"` at a specific position, use `insert_none_at(index, list)`.  
![Insert None At Example](images/insert_none_at_example.png)

### 4. Truth Tables
To generate a truth table for a boolean expression, use `table(vars, exp)`, where `vars` is a list of variable names and `exp` is a boolean expression.  
![Table Example](images/table_example.png)
