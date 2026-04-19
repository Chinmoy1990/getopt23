#!/bin/bash
filename=${@: -1}

while getopts "lts:u:" options; do
  case "${options}" in
    l)
      echo "Total lines in" "$filename" is "$(wc -l < "$filename")"
      ;;
    s)
      str=${OPTARG}
      sort -t',' -k"$str","$str" -n "$filename"
      ;;
  esac
done
