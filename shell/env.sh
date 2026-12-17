# Export the variables in ~/.env (paths, settings) and ~/.api_keys.env
# (secrets, never in git), when they exist. Source from ~/.bashrc.
# Both files are plain NAME=value lines.
for f in "$HOME/.env" "$HOME/.api_keys.env"; do
    if [ -f "$f" ]; then
        set -a  # export everything the file sets
        . "$f"
        set +a
    fi
done
unset f

# Days alive for the Starship prompt, then the greeting, in interactive shells
# only (see each file and custom.config.example).
. "${BASH_SOURCE[0]%/*}/days_alive.sh"
. "${BASH_SOURCE[0]%/*}/greeting.sh"
