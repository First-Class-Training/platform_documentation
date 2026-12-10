#!/usr/bin/env bash
# Import the First Class LMS user manual into docs/manuals/.
# Copies the task and reference pages and images/ (not full_page/, which no page uses),
# and tags PNG screenshots with the site's .screenshot style.
# The index pages (manuals/index.md and each role's index.md) are maintained here, not
# imported: the script lists any imported page that no index links to, so you can file it
# under a category and add it to the nav in zensical.toml.
set -euo pipefail
SRC="${1:-/home/sheena/workspace/first_class/First-Class-LMS.git/main/docs/user_manual}"
DEST="$(cd "$(dirname "$0")/.." && pwd)/docs/manuals"
ROLES="learner educator author admin reference"

for r in $ROLES; do
  find "$DEST/$r" -name '*.md' -not -name index.md -delete 2>/dev/null || true
  mkdir -p "$DEST/$r"
  find "$SRC/$r" -maxdepth 1 -name '*.md' -not -name index.md -exec cp {} "$DEST/$r/" \;
done
find "$DEST/images" \( -name '*.png' -o -name '*.drawio.svg' \) -delete 2>/dev/null || true
mkdir -p "$DEST/images"
cp "$SRC"/images/* "$DEST/images/"

# ![alt](../images/x.png)  ->  ![alt](../images/x.png){ .screenshot loading=lazy }
for r in $ROLES; do
  find "$DEST/$r" -name '*.md' -not -name index.md -print0 \
    | xargs -0 sed -i -E 's/^(\s*!\[[^]]*\]\([^)]*\.png\))\s*$/\1{ .screenshot loading=lazy }/'
done

for r in $ROLES; do
  for f in "$DEST/$r"/*.md; do
    b=$(basename "$f"); [ "$b" = index.md ] && continue
    grep -q "]($b)" "$DEST/$r/index.md" || echo "Not in $r/index.md: $r/$b"
  done
done
