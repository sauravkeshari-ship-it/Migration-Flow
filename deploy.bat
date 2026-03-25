@echo off
cd /d "C:\Users\Saurav Gupta\Downloads\wiom-prototype"
git add -A
git commit -m "swap screens, start button, final updates"
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  "C:\Program Files\GitHub CLI\gh.exe" repo create sauravg666/migration-and-recharge-slider --public --source=. --remote=origin --push
) else (
  git push -u origin migration-and-recharge-slider
)
echo.
echo === ENABLING GITHUB PAGES ===
"C:\Program Files\GitHub CLI\gh.exe" api repos/sauravg666/migration-and-recharge-slider/pages -X POST -f "source[branch]=migration-and-recharge-slider" -f "source[path]=/" 2>nul
echo.
echo DONE! Your live link:
echo https://sauravg666.github.io/migration-and-recharge-slider/prototype.html
echo.
pause
