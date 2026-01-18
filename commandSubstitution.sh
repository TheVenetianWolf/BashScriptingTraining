#!/bin/bash

# This is how Bash captures output from commands.
# The syntax $(command) runs the command inside the parentheses and substitutes its output in place.
# For example, to get the current date and time, we can use the date command.
# The output of the date command is captured and stored in the variable 'today'.
# We then print the value of 'today'.

today=$(date)
echo "Today is $today"
