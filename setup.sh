#!/usr/bin/env bash
# Tạo GitHub repo cho tinhgon Templates registry + push + tag (immutable).
# Yêu cầu: GitHub CLI `gh` đã đăng nhập (gh auth login).
# Dùng:   ./setup.sh <org>/<repo>        (vd: ./setup.sh tinhgon-templates/templates)
set -euo pipefail

REPO_SLUG="${1:-tinhgon-templates/templates}"
TAG="v1"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$HERE"

echo "==> Repo: $REPO_SLUG   Tag: $TAG"

# nếu file đang trỏ org/repo khác -> sed thay trong catalog.json + */tinhgon.template.json
DEFAULT_URL="https://github.com/tinhgon-templates/templates"
NEW_URL="https://github.com/$REPO_SLUG"
if [ "$NEW_URL" != "$DEFAULT_URL" ]; then
  echo "==> Đổi repo URL trong metadata: $DEFAULT_URL -> $NEW_URL"
  grep -rl "$DEFAULT_URL" . --include="*.json" | xargs -r sed -i "s#$DEFAULT_URL#$NEW_URL#g"
fi

if [ ! -d .git ]; then
  git init -q
  git add -A
  git -c user.name="${CODER_USER_FULL:-tinhgon}" -c user.email="${CODER_USER_EMAIL:-tinhgon@matbao.com}" commit -qm "feat: tinhgon templates registry (14 apps)"
fi

# tạo repo trên GitHub (public để worker clone không cần token) nếu chưa có
if ! gh repo view "$REPO_SLUG" >/dev/null 2>&1; then
  gh repo create "$REPO_SLUG" --public --source=. --remote=origin --push
else
  git remote add origin "https://github.com/$REPO_SLUG.git" 2>/dev/null || true
  git branch -M main
  git push -u origin main
fi

# tag immutable
git tag -f "$TAG"
git push -f origin "$TAG"

echo
echo "==> XONG. Cấu hình platform:"
echo "    Templates__CatalogUrl=https://raw.githubusercontent.com/$REPO_SLUG/$TAG/catalog.json"
