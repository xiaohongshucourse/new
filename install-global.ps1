# Windows version of install-global.sh.
# Installs the skills listed in SKILLS.md (downloaded from their source repos) plus the rules in AGENTS.md,
# for Claude Code and Codex, for every project on this computer. Needs git.
# Run from the repo folder:  powershell -ExecutionPolicy Bypass -File install-global.ps1   (safe to re-run to update)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'git is not installed. Install Git for Windows first: https://git-scm.com/download/win' }

$utf8 = New-Object System.Text.UTF8Encoding($false)
$home_ = $env:USERPROFILE
$claudeSkills = Join-Path $home_ '.claude\skills'
$agentSkills  = Join-Path $home_ '.agents\skills'
New-Item -ItemType Directory -Force $claudeSkills, $agentSkills, (Join-Path $home_ '.codex') | Out-Null

$work = Join-Path ([IO.Path]::GetTempPath()) ('skills-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $work | Out-Null
$count = 0
try {
  # Rows look like: | `name` | owner/repo | `path/in/repo` | date | purpose |
  foreach ($line in [IO.File]::ReadAllLines((Join-Path $PSScriptRoot 'SKILLS.md'), $utf8)) {
    if ($line -notmatch '^\|\s*`([^`]+)`\s*\|\s*([\w.-]+/[\w.-]+)\s*\|\s*`([^`]+)`') { continue }
    $name, $repo, $path = $Matches[1], $Matches[2], $Matches[3]
    $dir = Join-Path $work ($repo -replace '/', '__')
    if (-not (Test-Path $dir)) {
      & git -c core.longpaths=true clone -q --depth 1 "https://github.com/$repo.git" $dir 2>&1 | Out-Null
      if ($LASTEXITCODE -ne 0) { Write-Warning "SKIP $name`: could not download $repo"; continue }
    }
    $src = Join-Path $dir $path
    if (-not (Test-Path $src)) { Write-Warning "SKIP $name`: $path not found in $repo"; continue }
    foreach ($dest in @((Join-Path $claudeSkills $name), (Join-Path $agentSkills $name))) {   # Codex reads .agents\skills
      if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
      Copy-Item $src $dest -Recurse
    }
    $sha = (& git -C $dir rev-parse --short HEAD)
    Write-Host "installed $name  ($repo @ $sha)"
    $count++
  }
} finally { Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue }

# Put the rules between markers so a re-run replaces them and anything else in the file is kept.
$rules = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'AGENTS.md'), $utf8)
foreach ($f in @((Join-Path $home_ '.claude\CLAUDE.md'), (Join-Path $home_ '.codex\AGENTS.md'))) {
  $old = if (Test-Path $f) { [IO.File]::ReadAllText($f, $utf8) } else { '' }
  $old = [regex]::Replace($old, '(?s)<!-- my-skills start -->.*?<!-- my-skills end -->\r?\n?', '')
  [IO.File]::WriteAllText($f, $old + "<!-- my-skills start -->`n" + $rules + "`n<!-- my-skills end -->`n", $utf8)
}
# earshot tool (the earshot skills need it). Must come from GitHub: the PyPI name belongs to another project.
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) { $py = Get-Command py -ErrorAction SilentlyContinue }
if ($py) {
  & $py.Source -m pip install -q "earshot @ git+https://github.com/Leonxlnx/earshot"
  if ($LASTEXITCODE -ne 0) { Write-Warning 'earshot tool not installed (pip failed)' }
} else { Write-Warning 'Python not found, earshot tool skipped. Install Python 3.10+ from python.org, then re-run.' }

Write-Host "Done: $count skills + rules installed for Claude Code and Codex."
