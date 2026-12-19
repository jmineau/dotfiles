# Link this repo into your home folder (Windows). Safe to re-run.
# Never overwrites: anything that already exists is reported and left alone.
# Uses directory junctions, so it needs no admin rights or Developer Mode.
#
#   .\install.ps1 [machine]
#
# `machine` names this computer (m-pad, ...). It is remembered in
# ~\.config\dotfiles\machine, so later runs don't need it. With a machine
# name and a private overlay repo (default ~\.m-dots, or $env:DOTFILES_PRIVATE),
# that repo's skills and its machines\<machine>\agents\ folder are used as well.
param([string]$Machine, [string]$HomeDir = $HOME)
$repo = $PSScriptRoot
$private = if ($env:DOTFILES_PRIVATE) { $env:DOTFILES_PRIVATE } else { Join-Path $HomeDir '.m-dots' }

$saved = Join-Path $HomeDir '.config\dotfiles\machine'
if ($Machine) {
    New-Item -ItemType Directory -Force (Split-Path $saved) | Out-Null
    Set-Content -Path $saved -Value $Machine
} elseif (Test-Path $saved) {
    $Machine = (Get-Content $saved -TotalCount 1).Trim()
}
$privateShown = if (Test-Path $private) { $private } else { 'none' }
$machineShown = if ($Machine) { $Machine } else { 'none' }
Write-Host "repo: $repo   private: $privateShown   machine: $machineShown"

# Skills: one junction per skill. The first folder that has a skill wins, so
# a machine's own version of a skill replaces the shared one.
$skillDirs = @()
if ($Machine) { $skillDirs += Join-Path $private "machines\$Machine\agents\skills" }
$skillDirs += Join-Path $private 'agents\skills'
$skillDirs += Join-Path $repo 'agents\skills'
foreach ($dir in $skillDirs) {
    if (-not (Test-Path $dir)) { continue }
    Get-ChildItem $dir -Directory | ForEach-Object {
        $target = Join-Path $HomeDir ".claude\skills\$($_.Name)"
        if (-not (Test-Path $target)) {
            New-Item -ItemType Directory -Force (Split-Path $target) | Out-Null
            New-Item -ItemType Junction -Path $target -Target $_.FullName | Out-Null
            Write-Host "LINK  $target -> $($_.FullName)"
        }
    }
}

# Claude's global instructions: a file of imports, nothing else. The guides
# themselves are AGENTS.md files any agent can read. Windows cannot link a
# single file without admin rights, so this machine's guide is imported from
# the overlay repo directly.
$stub = Join-Path $HomeDir '.claude\CLAUDE.md'
$imports = @('@' + ($repo -replace '\\', '/') + '/agents/AGENTS.md')
$privateGuide = Join-Path $private 'agents\AGENTS.md'
if (Test-Path $privateGuide) { $imports += '@' + ($privateGuide -replace '\\', '/') }
$guide = Join-Path $private "machines\$Machine\agents\AGENTS.md"
if ($Machine -and (Test-Path $guide)) { $imports += '@' + ($guide -replace '\\', '/') }
if (-not (Test-Path $stub)) {
    New-Item -ItemType Directory -Force (Split-Path $stub) | Out-Null
    Set-Content -Path $stub -Value $imports
    Write-Host "WROTE $stub"
} else {
    foreach ($line in $imports) {
        if (-not (Select-String -Path $stub -SimpleMatch $line -Quiet)) {
            Write-Host "TODO  add this line to ${stub}:  $line"
        }
    }
}
