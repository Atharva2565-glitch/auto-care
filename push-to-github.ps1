# Auto Care — one-time GitHub push helper
# 1) Create an empty PUBLIC repo named "auto-care" at https://github.com/new (do NOT add a README)
# 2) Run this script from the auto-care folder and enter your GitHub username when asked.

param([string]$User = "")

if (-not $User) { $User = Read-Host "Enter your GitHub username" }
git remote remove origin 2>$null | Out-Null
git remote add origin "https://github.com/$User/auto-care.git"
git branch -M main
git push -u origin main
Write-Host "`nDone. Repo: https://github.com/$User/auto-care"
Write-Host "To go live: import it at https://vercel.com/new (see README 'Deploy live' section)."
