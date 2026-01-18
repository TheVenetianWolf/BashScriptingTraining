#!/bin/bash

# How automation scales with script arguments:
# 1. No Arguments: The script runs with default settings.
# 2. Single Argument: The script customizes its behavior based on one input.
# 3. Multiple Arguments: The script can handle various inputs to perform complex tasks.

# Function to display usage
usage() {
    echo "Usage: $0 [option1] [option2] ..."
    echo "No arguments: Runs with default settings."
    echo "Single argument: Customizes behavior based on one input."
    echo "Multiple arguments: Handles various inputs for complex tasks."
    exit 1
}
# Check the number of arguments
if [ $# -eq 0 ]; then
    echo "Running with default settings..."
    # Default behavior code here
elif [ $# -eq 1 ]; then
    echo "Running with one argument: $1"
    # Behavior based on single argument
else
    echo "Running with multiple arguments: $@"
    # Behavior based on multiple arguments
fi

# Example behavior based on arguments
for arg in "$@"; do
    echo "Processing argument: $arg"
    # Add specific processing for each argument here
done
# End of script