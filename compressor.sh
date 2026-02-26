#!/usr/bin/bash

# Help message
show_help() {
    echo "Usage:"
    echo "  $0 [OPTIONS] <directory> Compress the directory and remove previous version."
    echo
    echo "Options:"
    echo "  -c, --copy     Compress the directory and save a copy of previous version."
    echo "  -h, --help      Show this help message"
    echo
}

CHECK_MODE=false
DIR=""

# parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    (-h|--help)
      show_help
      exit 0
      ;;
    (-c|--copy)
      CHECK_MODE=true
      shift
      ;;
    (*)
      DIR="$1"
      shift
      ;;
  esac
done



if [[ -z "$DIR" ]]; then
    echo "Error: No directory provided."
    echo "Run '$0 --help' for usage."
    exit 1
fi

if [[ ! -d "$DIR" ]]; then
    echo "Error: '$DIR' is not a valid directory."
    exit 1
fi

# compress
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
BASENAME="$(basename "$DIR")"
PARENT_DIR="$(dirname "$DIR")"
ARCHIVE_NAME="${BASENAME}_${TIMESTAMP}.tar.gz"

compress () {
    echo "Compressing $DIR ..."
    tar -czf "$ARCHIVE_NAME" -C "$PARENT_DIR" "$BASENAME"
    echo "Done"
}

if $CHECK_MODE; then
    compress
else
    rm -f "${BASENAME}"_*.tar.gz
    compress
fi