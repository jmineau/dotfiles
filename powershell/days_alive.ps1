# Days alive: sets $env:DAYS_ALIVE, how many days since your birth date (the
# day of birth counts as day 1), for the Starship prompt to show. The
# PowerShell twin of shell/days_alive.sh; profile.ps1 dot-sources it.
#
# Reads BIRTHDATE = YYYYMMDD from ~\.custom.config (template:
# custom.config.example). Without it, DAYS_ALIVE is left unset and the prompt
# shows nothing.

function Update-DaysAlive {
    $env:DAYS_ALIVE = ([datetime]::Today - $global:DaysAliveBirth).Days + 1
}

$config = Join-Path $HOME '.custom.config'
if (Test-Path $config) {
    $birth = $null
    foreach ($line in Get-Content $config) {
        if ($line -match '^\s*BIRTHDATE\s*=\s*(\d{8})\s*$') { $birth = $Matches[1] }
    }
    if ($birth) {
        $global:DaysAliveBirth = [datetime]::ParseExact($birth, 'yyyyMMdd', $null)
        Update-DaysAlive
        # Starship calls this function before each prompt, so a window left
        # open past midnight moves to the next day. If your own profile
        # defines it too, call Update-DaysAlive from yours.
        if (-not (Test-Path Function:\Invoke-Starship-PreCommand)) {
            function global:Invoke-Starship-PreCommand { Update-DaysAlive }
        }
    }
}
Remove-Variable config, line, birth -ErrorAction SilentlyContinue
