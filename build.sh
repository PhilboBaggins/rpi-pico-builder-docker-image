#!/bin/sh

set -o nounset  # (set -u) No unset variables
set -o errexit  # (set -e) Exit if any statement returns non-true value

BUILD_DIRECTORY="build"
CMAKE_ARGS="-DCMAKE_BUILD_TYPE=Release"

# Create build directory and run cmake if necessary
if [ ! -d "$BUILD_DIRECTORY" ]; then
    mkdir -p "$BUILD_DIRECTORY"
    cd "$BUILD_DIRECTORY"
    eval cmake $CMAKE_ARGS ..
    cd ../
fi

# Build the project
make -C "$BUILD_DIRECTORY"
echo

# Read project name from CMakeLists.txt
PROJECT_NAME=$(grep -oP '(?<=^project\()[\w,-]+' CMakeLists.txt | head -n 1 || true)
if [ -z "$PROJECT_NAME" ]; then
    echo "Error: Could not determine project name from CMakeLists.txt"
    exit 1
fi

# Set release name based on project name and git version (or date/time if there is no git repository)
if git rev-parse --is-inside-work-tree 2>> /dev/null; then
    VERSION="$(git describe --always --tags --dirty)"
else
    VERSION="$(date +%Y-%m-%d_%H%M%S)"
fi
RELEASE_FILE="$PROJECT_NAME-$VERSION"

# Copy the built UF2 file and create a SHA1 checksum file
cp -vaf "$BUILD_DIRECTORY/$PROJECT_NAME.uf2" "$RELEASE_FILE.uf2"
sha1sum "$RELEASE_FILE.uf2" > "$RELEASE_FILE.txt"
