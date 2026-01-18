#!/bin/bash

# Functions in bash explained:
# 1. Defining a Function
greet() {
  echo "Hello, $1!"
}
# 2. Calling a Function
greet "Alice"
# 3. Function with Return Value
add() {
  local sum=$(( $1 + $2 ))
  echo $sum
}
result=$(add 5 10)
echo "Sum is: $result"
# 4. Function with Default Parameters
multiply() {
  local a=${1:-2}
  local b=${2:-3}
  echo $(( a * b ))
}
prod=$(multiply)
echo "Product is: $prod"
# 5. Recursive Function
# A recursive function is one that calls itself.
factorial() {
  if [ $1 -le 1 ]; then
    echo 1
  else
    local temp=$(( $1 - 1 ))
    local result=$(factorial $temp)
    echo $(( $1 * result ))
  fi
}
fact=$(factorial 5)
echo "Factorial is: $fact"
# 6. Function with Arrays
print_array() {
  local arr=("$@")
  for element in "${arr[@]}"; do
    echo "Element: $element"
  done
}
my_array=(Apple Banana Cherry)
print_array "${my_array[@]}"
# 7. Sourcing Functions from Another File
# Assuming we have another file named 'utils.sh' with a function 'say_goodbye'
# source utils.sh
# say_goodbye "Bob"
# This is how scripts are modularized and reused.

# Example of function to do the backup of a file:
backup_file() {
  local file_path=$1
  local backup_path="${file_path}.bak"
  if [ -f "$file_path" ]; then
    cp "$file_path" "$backup_path"
    echo "Backup of $file_path created at $backup_path"
  else
    echo "File $file_path does not exist."
  fi
}