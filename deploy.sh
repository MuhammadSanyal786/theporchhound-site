#!/bin/zsh
# usage: deploy.sh "<Channel folder>" <repo> <domain>
set -e
SRC="$HOME/Desktop/$1/website"; REPO=$2; DOM=$3
D=/private/tmp/claude-501/s/940201015948/scratchpad/deploy/$REPO
rm -rf "$D"; mkdir -p "$D"
rsync -a --exclude '_*' --exclude '*.md' --exclude '.DS_Store' --exclude '*.py' "$SRC"/ "$D"/
python3 /private/tmp/claude-501/s/940201015948/scratchpad/fixrefund.py "$D" "$DOM"
echo "$DOM" > "$D/CNAME"; touch "$D/.nojekyll"
cd "$D"; git init -q -b main; git add -A; git -c user.name="Zylvane Press" -c user.email="noreply@$DOM" commit -q -m "Publish $DOM"
if ! gh repo view MuhammadSanyal786/$REPO >/dev/null 2>&1; then gh repo create MuhammadSanyal786/$REPO --public --description "$DOM" >/dev/null; fi
git remote add origin https://github.com/MuhammadSanyal786/$REPO.git 2>/dev/null || true
git push -q -f origin main
echo "pushed $REPO: $(git ls-files | wc -l) files"
