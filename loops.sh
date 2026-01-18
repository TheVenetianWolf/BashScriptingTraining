#!/bin/bash

# Loops in bash:
# 1. For Loop
echo "For Loop:"
for i in {1..5}; do
  echo "Iteration $i"
done

# 2. While Loop
echo -e "\nWhile Loop:"
count=1
while [ $count -le 5 ]; do
  echo "Count is $count"
  ((count++))
done

# 3. Until Loop
echo -e "\nUntil Loop:"
num=1
until [ $num -gt 5 ]; do
  echo "Number is $num"
  ((num++))
done

# 4. Select Loop
echo -e "\nSelect Loop:"
PS3="Choose a fruit (1-3): "
select fruit in Apple Banana Cherry; do
  echo "You selected: $fruit"
  break
done    

# 5. Nested Loops
echo -e "\nNested Loops:"
for i in {1..3}; do
  for j in {A..C}; do
    echo "Outer: $i, Inner: $j"
  done
done

# 6. Loop with Break and Continue
echo -e "\nLoop with Break and Continue:"
for i in {1..10}; do
  if [ $i -eq 5 ]; then
    echo "Breaking at $i"
    break
  elif [ $((i % 2)) -eq 0 ]; then
    echo "Skipping even number $i"
    continue
  fi
  echo "Number: $i"
done

# This is how backups, scans, cleanups, and reports are automated.
echo -e "\nAutomation Example:"
for file in /path/to/directory/*; do
  echo "Processing $file"
  # Add your backup, scan, cleanup, or report commands here
done