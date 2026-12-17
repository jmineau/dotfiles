# Greeting: when PowerShell starts and ~\.custom.config (or, failing that,
# custom.config in the private overlay repo, $env:DOTFILES_PRIVATE, default
# ~\.m-dots) exists, print which day of your life it is (from
# $env:DAYS_ALIVE; dot-source days_alive.ps1 first) and a random quote. The
# PowerShell twin of shell/greeting.sh; profile.ps1 dot-sources it.
#
# The quotes are in assets\greeting_quotes\<mode>.txt in this repo, one per
# line, shared with bash. Pick the set with MODE under [messages] in
# ~\.custom.config; the default is positivity.

# Skip it when PowerShell only runs a command or a script. -NoExit means a
# person gets a prompt afterwards (the Claude desktop app's terminal starts
# PowerShell as `-NoExit -Command ...`), so that still counts as interactive.
$argv = [Environment]::GetCommandLineArgs()
$noninteractive = ($argv -match '^-noninteractive$') -or
    (($argv -match '^-(c|command|f|file|e|ec|encodedcommand)$') -and -not ($argv -match '^-noexit$'))
$config = Join-Path $HOME '.custom.config'
if (-not (Test-Path $config)) {
    $private = if ($env:DOTFILES_PRIVATE) { $env:DOTFILES_PRIVATE } else { Join-Path $HOME '.m-dots' }
    $config = Join-Path $private 'custom.config'
}
if (-not $noninteractive -and (Test-Path $config)) {
    $mode = 'positivity'
    foreach ($line in Get-Content $config) {
        if ($line -match '^\s*MODE\s*=\s*(\w+)') { $mode = $Matches[1].ToLower() }
    }
    $quotesDir = Join-Path (Split-Path $PSScriptRoot) 'assets\greeting_quotes'
    $quotes = Join-Path $quotesDir "$mode.txt"
    if (-not (Test-Path $quotes)) { $quotes = Join-Path $quotesDir 'positivity.txt' }

    if ($env:DAYS_ALIVE -match '^\d+$') {
        $days = [int]$env:DAYS_ALIVE
        $suffix = if (11..13 -contains $days % 100) { 'th' } else {
            switch ($days % 10) { 1 { 'st' } 2 { 'nd' } 3 { 'rd' } default { 'th' } }
        }
        Write-Host "`nToday is the $days$suffix day you've been alive!"
    }
    Write-Host (Get-Content $quotes -Encoding UTF8 | Where-Object { $_ } | Get-Random)
}
Remove-Variable argv, noninteractive, private, line, mode, config, quotesDir, quotes, days, suffix -ErrorAction SilentlyContinue
