#!/bin/bash

# Every command in bash returns an exit code (also known as a return status or exit status) when it finishes executing.
# The exit code is a numerical value that indicates the success or failure of the command.
# By convention, an exit code of 0 means that the command was successful, while any non-zero exit code indicates an error or failure.
# You can check the exit code of the last executed command using the special variable $?.

echo "HELLO WILLIAM!"
echo $? # This will print 0, indicating that the echo command was successful.
