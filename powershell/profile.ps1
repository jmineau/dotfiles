# PowerShell profile pieces. Dot-source this file from your own profile ($PROFILE):
#
#   . "$HOME\.dotfiles\powershell\profile.ps1"

# Starship (https://starship.rs) draws the prompt from starship\starship.toml
# in this repo, the same as on the Linux machines.
if (Get-Command starship -ErrorAction SilentlyContinue) {
    $env:STARSHIP_CONFIG = Join-Path (Split-Path $PSScriptRoot) 'starship\starship.toml'
    Invoke-Expression (& starship init powershell)
}
