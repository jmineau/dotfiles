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

# Login greeting, in interactive shells only (see custom.config.example).
if [[ $- == *i* ]] && [ -f "$HOME/.days_alive.py" ] && [ -f "$HOME/.custom.config" ]; then
    python3 "$HOME/.days_alive.py"
fi
