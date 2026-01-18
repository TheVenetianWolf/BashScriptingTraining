#!/bin/bash

# # Conditionals in bash scripting allow you to execute different blocks of code based on certain conditions.
# # The most common conditional statements are 'if', 'elif', 'else', and 'case'.
# # The syntax for an 'if' statement is as follows:
# # if [ condition ]; then
# #     # code to execute if condition is true
# # elif [ another_condition ]; then
# #     # code to execute if another_condition is true
# # else
# #     # code to execute if none of the above conditions are true
# # fi
# # Note that there must be spaces around the square brackets and the conditions.

if [ -f "etc/passwd" ]; then
    echo "The file /etc/passwd exists."
else
    echo "The file /etc/passwd does not exist."
fi

# Important details for beginners:
# 1. Always ensure there are spaces around the square brackets in the condition.
# 2. Use 'fi' to close the 'if' statement.
# 3. You can use various conditions such as file existence (-f), string comparison (=, !=), and numeric comparison (-eq, -ne, -lt, -gt).
# 4. You can nest conditionals for more complex logic.
# 5. The 'case' statement is another way to handle multiple conditions based on the value of a variable.
# Example of a case statement:
# case "$variable" in
#     pattern1)
#         # code for pattern1
#         ;;
#     pattern2)
#         # code for pattern2
#         ;;
#     *)
#         # default code
#         ;;
# esac  