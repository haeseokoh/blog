@echo off
echo Starting GitHub Pages deployment...
echo.

:: Check Git initialization
if not exist ".git" (
    echo [1/4] Initializing Git repository...
    git init
    git branch -M main
    git remote add origin https://github.com/haeseokoh/blog.git
) else (
    echo [1/4] Git repository already initialized.
)

echo [2/4] Staging changes...
git add .

echo [3/4] Creating commit...
git commit -m "feat: Add GitHub Pages showcase examples"

echo [4/4] Pushing to GitHub...
git push -u origin main

echo.
if %ERRORLEVEL% EQU 0 (
    echo Deployment completed successfully!
    echo Check your site at https://haeseokoh.github.io/blog/
    echo (It may take 1-2 minutes to go live)
) else (
    echo.
    echo An error occurred during deployment.
    echo Please check the error message above.
    echo If the remote repository has existing files, try 'git pull origin main --rebase' first.
)
echo.
pause
