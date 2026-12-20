#!/bin/sh
# Exercise the installed helper against disposable Git repositories.
set -eu
helper=$(cd "$(dirname "$0")/.." && pwd)/scripts/exclude-memory.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

expect_failure() {
    if sh "$helper" > "$tmp/log" 2>&1; then
        echo "Expected the helper to report $1" >&2
        exit 1
    fi
    grep -Fq "$1" "$tmp/log"
}

# A tracked note must leave both the index and local rules intact.
git init -q "$tmp/tracked"
cd "$tmp/tracked"
echo 'existing note' > MEMORY.md
git add MEMORY.md
git ls-files --stage > "$tmp/index"
printf '# existing rule' > .git/info/exclude
cp .git/info/exclude "$tmp/before"
expect_failure MEMORY.md
cmp .git/info/exclude "$tmp/before"
git ls-files --stage | cmp - "$tmp/index"

# Existing rules may lack a final newline. Repeated runs must be harmless.
git init -q "$tmp/project"
cd "$tmp/project"
printf '/scratch' > .git/info/exclude
printf '/build/\n' > .gitignore
mkdir -p .agents/memory agents/memory .agents/skills
touch MEMORY.md .agents/memory/old.md agents/memory/old.md .agents/skills/visible
sh "$helper"
cp .git/info/exclude "$tmp/once"
sh "$helper"
cmp .git/info/exclude "$tmp/once"
printf '/build/\n' | cmp - .gitignore
for file in scratch MEMORY.md memory.md .agents/memory/old.md agents/memory/old.md; do
    git check-ignore -q -- "$file"
done
git add --all
git ls-files > "$tmp/staged"
printf '.agents/skills/visible\n.gitignore\n' | cmp - "$tmp/staged"

# A project rule may take precedence over local excludes.
echo '!/MEMORY.md' >> .gitignore
expect_failure MEMORY.md

# Rules for a nested project must stay inside its directory.
git init -q "$tmp/parent"
cd "$tmp/parent"
mkdir 'app [one]'
(cd 'app [one]' && sh "$helper")
git check-ignore -q -- 'app [one]/MEMORY.md'
if git check-ignore -q -- MEMORY.md; then
    echo 'Nested project hid its parent memory' >&2
    exit 1
fi
echo 'Git exclusion tests passed.'
