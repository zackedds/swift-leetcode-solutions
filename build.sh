#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "(1/3) Running Python Generator..."
python3 generate.py

echo "(2/3) Building DocC Website..."
swift package --disable-sandbox generate-documentation \
    --target LeetCodeDocs \
    --output-path ./swift-study \
    --hosting-base-path swift-study \
    --transform-for-static-hosting

echo "(3/3) Build Complete!"
echo "The 'swift-study' folder is ready."

echo "(4/4) Deploying to Website Folder..."
# Remove the old version from the website repo to ensure no stale files remain
rm -rf ../zackedds.com/swift-study

# Copy the fresh build to the website repo
cp -r swift-study ../zackedds.com/

echo "Deployed successfully to ../zackedds.com/swift-study"