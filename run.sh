#!/bin/bash

file=$(ls *.yaml | head -n1)

fswatch -o $file | while read; do
  rendercv render "$file"
done