@echo off
cd /d "C:\Users\Saurav Gupta\Downloads\wiom-prototype"
git add -A
git commit -m "updates: black text, yellow screen text, slider pricing, nav links"
"C:\Program Files\GitHub CLI\gh.exe" repo create sauravg666/migration-and-recharge-slider --public --source=. --remote=origin --push 2>&1
if errorlevel 1 (
  git remote add origin https://github.com/sauravg666/migration-and-recharge-slider.git 2>nul
  git push -u origin migration-and-recharge-slider
)
echo DONE
pause
