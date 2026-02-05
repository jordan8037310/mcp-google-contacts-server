#!/bin/bash
set -e

# Extract version from tag and validate it matches semver pattern
VERSION=$1

if ! echo "$VERSION" | grep -qE '^v?[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.]+)?$'; then
    echo "Error: Invalid version format: '$VERSION'" >&2
    echo "Expected semver format (e.g., 1.2.3 or v1.2.3)" >&2
    exit 1
fi

# Strip leading 'v' if present
VERSION="${VERSION#v}"

echo "Updating version to: $VERSION"

# Replace version in setup.py using a safe delimiter
sed -i "s|version=\"[^\"]*\"|version=\"${VERSION}\"|g" setup.py
