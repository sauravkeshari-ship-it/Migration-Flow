Set-Location "C:\Users\Saurav Gupta\Downloads\wiom-prototype"
git add -A
git commit -m "migration and recharge slider prototype" --allow-empty
git remote remove origin 2>$null
git remote add origin https://github.com/sauravkeshari-ship-it/Migration-Flow.git
git branch -M main
git push -u origin main --force
