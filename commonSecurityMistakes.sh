#!/bin/bash

# Bash security mistakes are rarely about “hackers being clever” and almost always about scripts trusting the world too much.
# Here are some common security mistakes in bash scripts:
# 1. Not validating user input
# 2. Using insecure temporary files
# 3. Not handling errors properly
# 4. Using hardcoded credentials
# 5. Not restricting file permissions
# 6. Not using quotes around variables
# 7. Using eval with untrusted input
# 8. Not sanitizing environment variables
# 9. Not using secure communication protocols
# 10. Not keeping software up to date

# Trusting user input without thinking:
read -p "Enter your name: " name
echo "Hello, $name!"  # If the user inputs something malicious, it could lead to unexpected behavior.

rm $filename  # If $filename is not validated, it could lead to deletion of important files.

# The fix is boring but essential: always quote variables unless you have a very specific reason not to.
rm "$filename"

# Unquoted variables can lead to word splitting and globbing issues:
files="my file.txt anotherfile.txt"
for file in $files; do
    echo "Processing $file"
done

# This will not work as intended because "my file.txt" will be split into two words
# The fix is to always quote your variables:
for file in "$files"; do
    echo "Processing $file"
done

# Unquoted variables cause word splitting and glob expansion. 
# That means Bash helpfully “breaks things apart” for you. Helpfulness is lethal in security.
# Unquoted variables are bugs waiting to be exploited.

# Using predictable temporary files:
tempfile="/tmp/tempfile.txt"
echo "Temporary data" > "$tempfile"
# If multiple users run this script simultaneously, they could overwrite each other's data or read sensitive information.
# The fix is to use mktemp to create secure temporary files:
tempfile=$(mktemp /tmp/tempfile.XXXXXX).txt
echo "Temporary data" > "$tempfile"

# Secure scripts either use mktemp or avoid temporary files entirely. 
# Predictability is convenience for attackers.

# Relying on PATH without locking it down:
mycommand="mycommand"
$mycommand  # If an attacker places a malicious executable named "mycommand" in a directory listed in PATH, it could be executed instead of the intended command.
# The fix is to use absolute paths for critical commands or sanitize the PATH variable:
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
mycommand="/usr/bin/mycommand"
$mycommand

# Always use absolute paths for commands in scripts, or sanitize the PATH variable at the start of your script.
# Trusting the environment is a common source of vulnerabilities.

# Not validating user input:
read -p "Enter a filename to delete: " filename
rm "$filename"  # If the user inputs something like "/etc/passwd", it could lead to deletion of critical system files.
# The fix is to validate the input before using it:
if [[ "$filename" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    rm "$filename"
else
    echo "Invalid filename."
fi

# Always validate and sanitize user input before using it in your scripts.
# Never trust user input.

# Assuming scripts only run in “safe” environments:
# A script might be run in unexpected environments where assumptions about file permissions, available commands, or environment variables do not hold true.
# The fix is to always check the environment and handle unexpected situations gracefully:
if [[ ! -x "/usr/bin/somecommand" ]]; then
    echo "Required command not found."
    exit 1
fi  
# Always check for required commands, files, and permissions at the start of your script.
# Never assume the environment is safe or predictable.
# By being aware of these common mistakes and following best practices, you can write more secure bash scripts that are less vulnerable to exploitation.

# Security means assuming the environment is hostile unless proven otherwise.
# Secure scripts are defensive scripts.
# Security is about minimizing trust and maximizing validation.
# Always validate, always sanitize, always quote.
# Security is boring but essential.

# Using eval or unsafe command construction:
user_input="; rm -rf /"  # Malicious input
eval "echo Hello $user_input"  # This will execute the malicious command.
# The fix is to avoid eval and construct commands safely:
echo "Hello $user_input"  # This will safely print the input without executing it.
# Avoid using eval with untrusted input. Construct commands safely without executing unintended code.
# Eval is a common source of vulnerabilities. Avoid it whenever possible.

# Not handling errors properly:
cp source.txt destination.txt  # If the copy fails, the script continues without notifying the user.
# The fix is to check the exit status of commands and handle errors appropriately:
if ! cp source.txt destination.txt; then
    echo "Copy failed!"
    exit 1
fi
# Always check the exit status of commands and handle errors appropriately.
# Ignoring errors can lead to unexpected behavior and security vulnerabilities.

# Running everything as root “for convenience”
# Running scripts with elevated privileges can lead to severe security risks if the script is compromised.
# The fix is to run scripts with the least privileges necessary and use sudo only when absolutely required:
# Instead of running the entire script as root, use sudo for specific commands that require elevated privileges only.
# Always run scripts with the least privileges necessary. Avoid running as root unless absolutely necessary.
# Principle of least privilege is a fundamental security concept.

# Most Bash security mistakes come from one belief:

# “Nothing malicious will happen here.”

# Bash was designed to glue trusted tools together in a trusted environment. Modern systems are neither trusted nor static. Secure Bash scripting means constantly asking:

# “What if this input is hostile?”
# “What if this command fails?”
# “What if this runs as root?”

# When you start thinking that way, the mistakes stop looking random. They become predictable.
# Security is about mindset as much as technique.
# Secure Bash scripting is about minimizing trust, maximizing validation, and always being prepared for the unexpected.
