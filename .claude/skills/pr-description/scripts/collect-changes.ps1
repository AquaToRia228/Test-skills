# Collects everything needed to write a PR description for the current branch.
# Usage: powershell -File collect-changes.ps1 [-Base <branch>]
param([string]$Base)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Output "ERROR: git is not installed or not on PATH. Install Git for Windows, then rerun."
    exit 1
}
git rev-parse --is-inside-work-tree *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Output "ERROR: not inside a git repository."
    exit 1
}

# 1. Base branch: argument > existing PR > repo default > main > master
if (-not $Base -and (Get-Command gh -ErrorAction SilentlyContinue)) {
    $Base = gh pr view --json baseRefName -q .baseRefName 2>$null
    if (-not $Base) { $Base = gh repo view --json defaultBranchRef -q .defaultBranchRef.name 2>$null }
}
if (-not $Base) {
    foreach ($candidate in 'main', 'master') {
        git rev-parse --verify --quiet $candidate *> $null
        if ($LASTEXITCODE -eq 0) { $Base = $candidate; break }
    }
}
if (-not $Base) {
    Write-Output "ERROR: could not find a base branch. Pass one with -Base <branch>."
    exit 1
}

$branch = git rev-parse --abbrev-ref HEAD
Write-Output "BASE: $Base"
Write-Output "BRANCH: $branch"

Write-Output "`n## COMMITS"
$log = git log --format="%h %s%n%b" "$Base..HEAD"
if (-not $log) { Write-Output "(no commits ahead of $Base)" } else { $log }

Write-Output "`n## ISSUES REFERENCED"
$issues = $log | Select-String -Pattern '#\d+' -AllMatches | ForEach-Object { $_.Matches.Value } | Sort-Object -Unique
if ($issues) { $issues -join ' ' } else { Write-Output "(none)" }

Write-Output "`n## FILES (A=added, M=modified, D=deleted, R=renamed)"
git diff --name-status "$Base...HEAD"

Write-Output "`n## DIFF STAT"
git diff --stat "$Base...HEAD"

Write-Output "`n## TEST FILES TOUCHED"
$tests = git diff --name-only "$Base...HEAD" | Where-Object { $_ -match '(\.test\.|\.spec\.|(^|/)tests?/)' }
if ($tests) { $tests } else { Write-Output "(none)" }
