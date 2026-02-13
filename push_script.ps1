$git = "C:\Program Files\Git\cmd\git.exe"
Write-Host "Configuring Git identity..."
& $git config user.name "Tex Staal"
& $git config user.email "texstaal@gmail.com"

Write-Host "Initializing repository..."
& $git init

Write-Host "Adding files..."
& $git add .

Write-Host "Committing..."
& $git commit -m "Initial commit of Staal Real Estate website"

Write-Host "Renaming branch to main..."
& $git branch -M main

Write-Host "Configuring remote..."
& $git remote remove origin 2>$null
& $git remote add origin https://github.com/texstaal/staalre.git

Write-Host "Pushing to GitHub (Please check for a login popup)..."
& $git push -u origin main
