#!/bin/bash

# Automation often needs to interact with users to get input.
# The 'read' command is used to take input from the user and store it in a variable.
# The syntax is: read variable_name
# After executing this command, the script will pause and wait for the user to type something and press Enter.
# The input will then be stored in the specified variable.

# The -p option allows you to display a prompt message before waiting for input.

read -p "Enter a filename: " filename # Prompts the user to enter a filename and stores it in the variable 'filename'.
echo "You entered: $filename" # This will print the filename entered by the user.
