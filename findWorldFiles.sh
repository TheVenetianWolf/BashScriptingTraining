#!/bin/bash

# Script to find all files on the system that are writable by others (world-writable)
output="writable_files_$(date +%F).txt" # Output file with current date

# Find world-writable files and redirect output to the file
find / -type f -perm -0002 2>/dev/null > "$output" # Suppress errors and save results

# Notify user of completion
echo "Scan complete. Results saved to $output"

# Example usage of pipes to analyze the results
# Count the number of world-writable files found
file_count=$(cat "$output" | wc -l) # Using pipes to count lines in the output file
echo "Total world-writable files found: $file_count"
# End of script 