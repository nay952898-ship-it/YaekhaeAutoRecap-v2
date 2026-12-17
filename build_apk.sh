#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "============================================"
echo "  Yaekhae Recaps Studio Pro (ice ai) Setup"
echo "============================================"
pkg install -y git unzip >/dev/null 2>&1 || true

DIR="$(pwd)"
git config --global --add safe.directory "$DIR" || true
if [ ! -d ".git" ]; then
  git init
fi
git branch -M main
git add .
git commit -m "Yaekhae Recaps Studio Pro v3.0 clean build" || true

echo ""
echo "✅ ဖိုင်အားလုံး အဆင်သင့် ဖြစ်ပါပြီ!"
echo "👉 GitHub ပေါ် Push တင်ရန် Token ထည့်ပြီး Run ပါ:"
read -p "GitHub Token (ghp_...): " TOKEN
if [ -n "$TOKEN" ]; then
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://nay952898-ship-it:${TOKEN}@github.com/nay952898-ship-it/YaekhaeAutoRecap-v2.git"
  git push -u origin main --force
  echo ""
  echo "🚀 Push အောင်မြင်ပါပြီ! GitHub Actions မှာ APK ဒေါင်းလုဒ်ဆွဲနိုင်ပါပြီ:"
  echo "https://github.com/nay952898-ship-it/YaekhaeAutoRecap-v2/actions"
else
  echo "⚠️ Token မထည့်ထားလို့ Push မလုပ်ရသေးပါဘူး။"
fi
