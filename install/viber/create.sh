#!/bin/bash

file="viber.desktop"
destination="$HOME/.local/share/applications/"
dest_file="$destination/$file"

exec "./update.sh"

mkdir -p "$destination"
cp "$file" "$dest_file"
sed -i "s|__HOME__|$HOME|g" "$dest_file"
