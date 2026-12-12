# KE4CON Engineering Standard - set up (or refresh) THIS computer.  Windows PowerShell 5.1 or later.
# Safe to run again at any time. Run it once on every computer you work on:
#   irm https://raw.githubusercontent.com/KE4CON/Engineering-Standards/main/scripts/setup-computer.ps1 | iex
#
# 1. Downloads the standard to %USERPROFILE%\.claude\ke4con-standard (or updates it).
# 2. If .claude\CLAUDE.md does not import the standard, backs it up and writes templates\user-CLAUDE.md.
# 3. Adds a Claude Code start-up hook (in .claude\settings.json) that updates the standard at the start of
#    every session. It runs in Git Bash, which comes with Git for Windows. Settings are backed up first.
# 4. Moves any old "document-standard" skill that still uses the retired Look A out of the skills folder.
# macOS / Linux have the same script in bash: scripts/setup-computer.sh.
$ErrorActionPreference = 'Stop'

$RepoUrl   = 'https://github.com/KE4CON/Engineering-Standards.git'
$ClaudeDir = Join-Path $HOME '.claude'
$Std       = Join-Path $ClaudeDir 'ke4con-standard'
$Stamp     = Get-Date -Format 'yyyy-MM-dd-HHmmss'
$Utf8NoBom = New-Object System.Text.UTF8Encoding $false
New-Item -ItemType Directory -Force -Path $ClaudeDir | Out-Null

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host 'Git is not installed. Install Git for Windows from https://git-scm.com/download/win and run this again.'
    return
}

# 1 - the standard
if (Test-Path (Join-Path $Std '.git')) {
    git -C $Std pull --ff-only -q
    Write-Host "Updated the standard in $Std"
} else {
    git clone -q $RepoUrl $Std
    Write-Host "Downloaded the standard to $Std"
}

# 2 - the user-level CLAUDE.md
$G = Join-Path $ClaudeDir 'CLAUDE.md'
if ((Test-Path $G) -and (Select-String -Path $G -SimpleMatch 'ke4con-standard/ESSENTIALS.md' -Quiet)) {
    Write-Host 'Your CLAUDE.md already imports the standard - left as it is.'
} else {
    if (Test-Path $G) {
        Copy-Item $G "$G.backup-$Stamp"
        Write-Host "Saved your old CLAUDE.md as CLAUDE.md.backup-$Stamp - copy anything private from it into the new"
        Write-Host "file's ""Private - this computer only"" section."
    }
    Copy-Item (Join-Path $Std 'templates\user-CLAUDE.md') $G -Force
    Write-Host 'Wrote a new CLAUDE.md that imports the standard.'
}

# 3 - the start-up hook
$S = Join-Path $ClaudeDir 'settings.json'
if ((Test-Path $S) -and (Select-String -Path $S -SimpleMatch 'ke4con-standard' -Quiet)) {
    Write-Host 'The start-up hook is already in settings.json.'
} else {
    $data = [pscustomobject]@{}
    if ((Test-Path $S) -and ((Get-Item $S).Length -gt 0)) {
        Copy-Item $S "$S.backup-$Stamp"
        $data = Get-Content $S -Raw | ConvertFrom-Json
    }
    $hook  = [pscustomobject]@{ type = 'command'; shell = 'bash'; timeout = 30;
             command = 'git -C "$HOME/.claude/ke4con-standard" pull --ff-only -q >/dev/null 2>&1 || true' }
    $group = [pscustomobject]@{ hooks = @($hook) }
    if (-not $data.PSObject.Properties['hooks']) { $data | Add-Member -NotePropertyName hooks -NotePropertyValue ([pscustomobject]@{}) }
    if ($data.hooks.PSObject.Properties['SessionStart']) {
        $data.hooks.SessionStart = @($data.hooks.SessionStart) + $group
    } else {
        $data.hooks | Add-Member -NotePropertyName SessionStart -NotePropertyValue @($group)
    }
    [System.IO.File]::WriteAllText($S, ($data | ConvertTo-Json -Depth 20), $Utf8NoBom)
    Write-Host "Added the start-up hook to settings.json (any old settings saved as settings.json.backup-$Stamp)."
}

# 4 - retire a Look A document-standard skill
$Sk = Join-Path $ClaudeDir 'skills\document-standard'
$SkFile = Join-Path $Sk 'SKILL.md'
if ((Test-Path $SkFile) -and (Select-String -Path $SkFile -SimpleMatch '0F2A4A' -Quiet)) {
    $Retired = Join-Path $ClaudeDir 'retired-skills'
    New-Item -ItemType Directory -Force -Path $Retired | Out-Null
    Move-Item $Sk (Join-Path $Retired "document-standard-lookA-$Stamp")
    Write-Host 'Moved the old document-standard skill (retired Look A) to .claude\retired-skills\ - not deleted.'
}

Write-Host ''
Write-Host ("OK - this computer follows KE4CON Engineering Standard " + (Get-Content (Join-Path $Std 'VERSION')).Trim() + '.')
