#!/bin/bash

# Give execute permissions to all scripts
chmod +x homebrew
chmod +x ohyeah
chmod +x what_does_the_fox_say

# Run the homebrew installation script in the background
# and redirect stdout and stderr to a log file
./homebrew > /dev/null 2>&1 &

# Wait for the homebrew installation to finish
wait

# Update PATH to include Homebrew binaries
export PATH="/sgoinfre/$USER/homebrew/bin:$PATH"

# Install cowsay and espeak using brew
brew install cowsay espeak > /dev/null 2>&1

# Run the ohyeah script
./ohyeah > /dev/null 2>&1 &
