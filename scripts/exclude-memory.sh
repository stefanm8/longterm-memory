#!/bin/sh
# Run from the project root. Git resolves the shared exclude file for worktrees.
set -eu

prefix=$(git rev-parse --show-prefix)
# Anchor rules to this project, even in a subdirectory with glob characters.
prefix=$(printf '%s' "$prefix" | sed 's/[][\\*?]/\\&/g')
exclude=$(git rev-parse --git-path info/exclude)
mkdir -p "$(dirname "$exclude")"
if [ -L "$exclude" ]; then
    echo "Local Git exclude file is a symlink. Check its target before editing." >&2
    exit 1
fi

set -- MEMORY.md memory.md .agents/memory/ agents/memory/
for path do
    rule="/$prefix$path"
    if [ ! -f "$exclude" ] || ! grep -Fxq "$rule" "$exclude"; then
        if [ -s "$exclude" ] && [ -n "$(tail -c 1 "$exclude")" ]; then
            printf '\n' >> "$exclude"
        fi
        printf '%s\n' "$rule" >> "$exclude"
    fi
done

tracked=$(git ls-files -- "$@")
if [ -n "$tracked" ]; then
    printf 'Git already tracks these paths. The index is unchanged.\n%s\n' "$tracked" >&2
    exit 1
fi

for path do
    if ! git check-ignore -q -- "$path"; then
        printf 'Git is still allowing %s. Check for an overriding ignore rule.\n' "$path" >&2
        exit 1
    fi
done
