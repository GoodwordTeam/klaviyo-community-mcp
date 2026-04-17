#!/bin/bash
# Build the klaviyo-community.mcpb extension bundle
set -e

cd "$(dirname "$0")"

# Remove old bundle if it exists
rm -f klaviyo-community.mcpb

# Create the mcpb (zip archive) with all required files
zip -r klaviyo-community.mcpb \
  manifest.json \
  package.json \
  node_modules/ \
  server/ \
  -x "build.sh" "*.mcpb"

echo ""
echo "Built: klaviyo-community.mcpb"
echo "Size: $(du -h klaviyo-community.mcpb | cut -f1)"
