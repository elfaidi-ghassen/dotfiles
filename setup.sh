#!/bin/bash

# we figure it out based on the this script (when it's executed) 
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d_%H%M%S)"

# Files/folders to exclude from linking
EXCLUDE=(
    ".git"
    "README.md"
    "setup.sh",
    "fresh.sh"
)

for file in "$DOTFILES_DIR"/.*; do
    basename=$(basename "$file")
    
    # Skip . and ..
    [ "$basename" = "." ] && continue
    [ "$basename" = ".." ] && continue
    
    # Skip excluded items
    if [[ " ${EXCLUDE[@]} " =~ " ${basename} " ]]; then
        continue
    fi
    
    target="$HOME/$basename"
    
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$BACKUP_DIR/"

        echo "Backed up $basename to $BACKUP_DIR/"
    fi
    
    ln -sf "$file" "$target"
    echo "Linked $basename"
done

echo "All dotfiles linked!"