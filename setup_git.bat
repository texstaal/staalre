@echo off
echo checking for git...
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo Git is not installed or not in your PATH.
    echo Please install Git from https://git-scm.com/ and try again.
    pause
    exit /b
)

echo Initializing Git repository...
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/texstaal/staalre.git
echo Pushing to GitHub...
git push -u origin main
echo Done!
pause
