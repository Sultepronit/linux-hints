#!/bin/bash

file="viber.desktop"
destination="$HOME/.local/share/applications/"
dest_file="$destination/$file"

mkdir -p "$destination"
cp "$file" "$dest_file"
sed -i "s|__HOME__|$HOME|g" "$dest_file"

exec "./update.sh"
