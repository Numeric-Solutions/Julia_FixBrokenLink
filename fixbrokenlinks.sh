#!/usr/bin/env bash

# fix all broken symbolic link in current directory
# usage fixbrokenlinks.sh old_string new_str
# replaces old_string with new_str in symbolic link target path

# Check if correct number of arguments provided
if [ $# -ne 2 ]; then
    filename="$0"
    echo "Replaces old_string with new_str in symbolic link target path for all broken links"
    echo "Usage: $0 old_string new_string"
    exit 1
fi

old_string="$1"
new_string="$2"

# Find all symbolic links in current directory (non-recursive)
for link in *; do
    # Check if it's a symbolic link
    if [ -L "$link" ]; then
        if [ ! -e "$link" ]; then
            old_target=$(readlink "$link")
            
            new_target=$(echo "$old_target" | sed "s|$old_string|$new_string|g")
            
            if [ -e "$new_target" ]; then
                echo "Fixing: $link"
                rm "$link"
                ln -s "$new_target" "$link"
            else
                echo "Cannot fix: $link (target not found: $new_target)"
            fi
        fi
    fi
done

exit 0