#!/bin/bash

# Pipes connect commands like Lego bricks.
# The output of one command becomes the input of the next.
# This allows for powerful data processing in a single line.
# Example: List files, filter for .txt, sort them, and count lines.
ls -l | grep "\.txt$" | sort | wc -l
# Here, 'ls -l' lists files, 'grep' filters for .txt files,
# 'sort' orders them, and 'wc -l' counts the lines.
# Each command processes the data step-by-step.
# End of script

# Security log analysis example:
# Extract failed login attempts from auth.log, sort them, and count unique IPs.
grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -nr
# This command sequence helps identify potential security threats by analyzing failed login attempts.
# End of script