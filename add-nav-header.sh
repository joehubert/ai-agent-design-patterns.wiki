#!/bin/bash

# Navigate through all markdown files in the current directory
for file in *.md; do
    # Check if the file exists and is a regular file
    if [[ -f "$file" ]]; then
        # Read the first line of the file
        first_line=$(head -n 1 "$file")
        
        # Check if the first line matches our pattern (## Classification)
        if [[ "$first_line" == "## Classification" ]]; then
            echo "Processing $file..."
            
            # Create a temporary file with the navigation header followed by the original content
            {
                echo "[Home](Home)::[Overview of Patterns](Overview-of-Patterns)"
                echo ""
                cat "$file"
            } > "${file}.tmp"
            
            # Replace the original file with the temporary file
            mv "${file}.tmp" "$file"
            echo "Added navigation header to $file"
        else
            echo "Skipping $file - doesn't start with '## Classification'"
        fi
    fi
done

echo "Processing complete!"