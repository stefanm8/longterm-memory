#!/bin/sh
# Run from the project root, which may be inside a larger repository.
set -eu
set -- MEMORY.md memory.md .agents/memory/ agents/memory/

# Ignore rules cannot protect paths already in the index.
tracked=$(git ls-files -- "$@")
if [ -n "$tracked" ]; then
    printf 'Git already tracks these paths. No changes made.\n%s\n' "$tracked" >&2
    exit 1
fi

# Git resolves the common exclude file for linked worktrees.
exclude=$(git rev-parse --git-path info/exclude)
if [ -L "$exclude" ]; then
    echo "Local Git exclude file is a symlink. Check its target before editing." >&2
    exit 1
fi

# Escape glob characters in the project path, leaving sibling projects visible.
prefix=$(git rev-parse --show-prefix)
prefix=$(printf '%s' "$prefix" | sed 's/[][\\*?]/\\&/g')
missing=$(
    for path do
        rule="/$prefix$path"
        if [ ! -f "$exclude" ] || ! grep -Fxq "$rule" "$exclude"; then
            printf '%s\n' "$rule"
        fi
    done
)
if [ -n "$missing" ]; then
    mkdir -p "$(dirname "$exclude")"
    # Separate the new block even when the previous rule has no final newline.
    printf '\n%s\n' "$missing" >> "$exclude"
fi

for path do
    if ! git check-ignore -q -- "$path"; then
        printf 'Git still includes %s. Check for an overriding ignore rule.\n' "$path" >&2
        exit 1
    fi
done
