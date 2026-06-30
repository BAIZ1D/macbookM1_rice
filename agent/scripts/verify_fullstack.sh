#!/bin/bash

echo "--- Full-Stack Tool Verification ---"

# Node.js
if command -v node >/dev/null 2>&1; then
    echo "Node.js: $(node -v)"
else
    echo "Node.js: NOT FOUND"
fi

# Go
if command -v go >/dev/null 2>&1; then
    echo "Go: $(go version)"
else
    echo "Go: NOT FOUND"
fi

# Rust
if command -v rustc >/dev/null 2>&1; then
    echo "Rust: $(rustc --version)"
    echo "Cargo: $(cargo --version)"
else
    echo "Rust: NOT FOUND"
fi

# Package Managers
echo "Package Managers:"
[ -x "$(command -v pnpm)" ] && echo "  - pnpm: $(pnpm -v)" || echo "  - pnpm: NOT FOUND"
[ -x "$(command -v yarn)" ] && echo "  - yarn: $(yarn -v)" || echo "  - yarn: NOT FOUND"

# Databases
echo "Databases:"
[ -x "$(command -v psql)" ] && echo "  - PostgreSQL: $(psql --version | head -n 1)" || echo "  - PostgreSQL: NOT FOUND"
[ -x "$(command -v redis-cli)" ] && echo "  - Redis: $(redis-cli --version)" || echo "  - Redis: NOT FOUND"

echo "--- Check complete ---"
