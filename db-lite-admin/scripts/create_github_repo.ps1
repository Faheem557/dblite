param(
    [string]$Org = 'FHMdeveloper',
    [string]$Repo = 'db-lite-admin',
    [ValidateSet('public','private')][string]$Visibility = 'public'
)

# Usage: run this script from the package root directory.
# Example: `pwsh .\scripts\create_github_repo.ps1 -Org FHMdeveloper -Repo db-lite-admin`

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $here\..\

Write-Host "Creating GitHub repo $Org/$Repo (visibility: $Visibility)"

if (Get-Command gh -ErrorAction SilentlyContinue) {
    $flag = if ($Visibility -eq 'public') { '--public' } else { '--private' }
    gh repo create "$Org/$Repo" $flag --source . --remote origin --push --confirm
    if ($LASTEXITCODE -ne 0) { throw 'gh repo create failed' }
    Write-Host 'Repository created and pushed using gh.'
    return
}

$token = $env:GITHUB_TOKEN
if (-not $token) {
    Write-Error 'gh not found and GITHUB_TOKEN not set. Install GitHub CLI or set GITHUB_TOKEN.'
    exit 1
}

Write-Host 'gh not found — using GitHub REST API via GITHUB_TOKEN'

$body = @{ name = $Repo; description = 'db-lite-admin package'; private = ($Visibility -ne 'public') } | ConvertTo-Json

$uri = "https://api.github.com/orgs/$Org/repos"

try {
    Invoke-RestMethod -Uri $uri -Method Post -Headers @{ Authorization = "token $token"; 'User-Agent' = 'create-repo-script' } -Body $body -ContentType 'application/json'
} catch {
    Write-Error "Failed to create repo via API: $_"
    exit 1
}

$remoteUrl = "https://github.com/$Org/$Repo.git"
git remote remove origin -ErrorAction SilentlyContinue
git remote add origin $remoteUrl

# Push main branch. If GITHUB_TOKEN is present, configure temporary credential helper.
if ($token) {
    $secureUrl = "https://x-access-token:$token@github.com/$Org/$Repo.git"
    git push --set-upstream $secureUrl main
} else {
    git push --set-upstream origin main
}

Write-Host 'Pushed local repo to remote. Visit https://github.com/'$Org'/'$Repo
