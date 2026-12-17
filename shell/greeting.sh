# Greeting: when an interactive shell starts and ~/.custom.config exists,
# print which day of your life it is (from DAYS_ALIVE; source days_alive.sh
# first) and a random quote. Source from ~/.bashrc; env.sh does this for you.
#
# The quotes are in assets/greeting_quotes/<mode>.txt, one per line.
# Pick the set with MODE under [greeting] in ~/.custom.config (template:
# custom.config.example); the default is positivity.
#
# Bash builtins only, so it starts instantly.

if [[ $- == *i* && -f $HOME/.custom.config ]]; then
    _greeting_mode=positivity
    while IFS='= ' read -r _key _value; do
        [[ ${_key^^} == MODE ]] && _greeting_mode=${_value%$'\r'}
    done < "$HOME/.custom.config"
    _greeting_dir="${BASH_SOURCE[0]%/*}/../assets/greeting_quotes"
    [ -f "$_greeting_dir/${_greeting_mode,,}.txt" ] || _greeting_mode=positivity
    mapfile -t _greeting_quotes < "$_greeting_dir/${_greeting_mode,,}.txt"

    if [[ $DAYS_ALIVE =~ ^[0-9]+$ ]]; then
        case $(( DAYS_ALIVE % 100 )) in
            11|12|13) _greeting_suffix=th ;;
            *) case $(( DAYS_ALIVE % 10 )) in
                   1) _greeting_suffix=st ;;
                   2) _greeting_suffix=nd ;;
                   3) _greeting_suffix=rd ;;
                   *) _greeting_suffix=th ;;
               esac ;;
        esac
        printf "\nToday is the %d%s day you've been alive!\n" "$DAYS_ALIVE" "$_greeting_suffix"
    fi
    (( ${#_greeting_quotes[@]} )) && printf '%s\n' "${_greeting_quotes[RANDOM % ${#_greeting_quotes[@]}]}"
    unset _key _value _greeting_mode _greeting_dir _greeting_quotes _greeting_suffix
fi
