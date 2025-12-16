# Function to convert all PNGs (case-insensitive) to JPGs
png2jpg() {
    # set -e

    # Localize variables to the function's scope
    local file filename
    local converted_count=0

    # Loop over all files ending in .png
    # (#i) = case-insensitive globbing (matches .png, .PNG, .Png, etc.)
    # (.) = matches only regular files (not directories)
    for file in (#i)*.png(.); do
        # Get the filename without the .png/.PNG extension
        filename="${file%.*}"
        # Convert the file using sips
        sips -s format jpeg -s formatOptions 98 "$file" --out "${filename}.jpg"
        echo "Converted $file to ${filename}.jpg"
        # Remove the original PNG file
        rm "$file"
        ((converted_count++))
    done
    if (( converted_count > 0 )); then
        echo "Conversion complete! Converted $converted_count files."
    else
        echo "No .png files found to convert."
    fi
}
