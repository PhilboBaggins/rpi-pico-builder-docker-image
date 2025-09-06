#!/bin/sh

set -o nounset  # (set -u) No unset variables
set -o errexit  # (set -e) Exit if any statement returns non-true value

BUILD_DIRECTORY="build"
CMAKE_ARGS="-DCMAKE_BUILD_TYPE=Release"
COPY_SDK_IMPORT_FILE=false
PROJECT_DIRECTORY="$(pwd)"

# Parse arguments
while [ $# -gt 0 ]; do
    case "$1" in
        -p|--project-dir)
            PROJECT_DIRECTORY="$2"
            shift 2
            ;;
        -b|--build-dir)
            BUILD_DIRECTORY="$2"
            shift 2
            ;;
        -c|--copy-sdk-import-file)
            COPY_SDK_IMPORT_FILE=true
            shift 1
            ;;
        --help)
            echo "Usage: $0 [options]"
            echo "Options:"
            echo "  -p, --project-dir <dir>     Specify project directory (default: current directory)"
            echo "  -b, --build-dir <dir>       Specify build directory (default: build)"
            echo "  -c, --copy-sdk-import-file  Copy pico_sdk_import.cmake from Pico SDK directory"
            echo "  --help                      Show this help message"
            exit 0
            ;;
        *)
            echo "Error: Unknown argument: $1"
            exit 1
            ;;
    esac
done

# Change to the project directory
cd "$PROJECT_DIRECTORY"
echo "Now in directory: $(pwd)"

# Copy pico_sdk_import.cmake if requested
if [ "$COPY_SDK_IMPORT_FILE" = true ]; then
    echo "Copying pico_sdk_import.cmake from SDK directory..."
    cp "$PICO_SDK_PATH/external/pico_sdk_import.cmake" "./"
    touch AAA
fi

# Create build directory and run cmake if necessary
if [ ! -d "$BUILD_DIRECTORY" ]; then
    mkdir -p "$BUILD_DIRECTORY"
    cd "$BUILD_DIRECTORY"
    cmake $CMAKE_ARGS ..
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
