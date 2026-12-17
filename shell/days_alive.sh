# Days alive: exports DAYS_ALIVE, how many days since your birth date (the
# day of birth counts as day 1), for the Starship prompt to show. Source from
# ~/.bashrc in interactive shells; env.sh does this for you.
#
# Reads BIRTHDATE = YYYYMMDD from ~/.custom.config (template:
# custom.config.example). Without it, DAYS_ALIVE is left unset and the prompt
# shows nothing.
#
# Bash builtins only (no python, no date), so it adds no noticeable time to
# starting a shell or drawing a prompt. Needs bash 4.2 or newer.

# Sets _days_alive_n to the number of days from 1970-01-01 to a date
# (Howard Hinnant's days_from_civil). Integer arithmetic, so no time zone or
# daylight saving time can shift it.
_days_alive_civil() {  # <year> <month> <day>
    local y=$((10#$1)) m=$((10#$2)) d=$((10#$3))
    (( y -= m <= 2 ))
    local era=$(( (y >= 0 ? y : y - 399) / 400 ))
    local yoe=$(( y - era * 400 ))
    local doy=$(( (153 * (m > 2 ? m - 3 : m + 9) + 2) / 5 + d - 1 ))
    local doe=$(( yoe * 365 + yoe / 4 - yoe / 100 + doy ))
    _days_alive_n=$(( era * 146097 + doe - 719468 ))
}

# Recount when the date has changed, so a terminal left open past midnight
# moves to the next day. Runs before each Starship prompt.
_days_alive_update() {
    local today
    printf -v today '%(%Y%m%d)T' -1
    [[ $today == "$_days_alive_today" ]] && return
    _days_alive_today=$today
    _days_alive_civil "${today:0:4}" "${today:4:2}" "${today:6:2}"
    export DAYS_ALIVE=$(( _days_alive_n - _days_alive_birth + 1 ))
}

if [[ $- == *i* && -f $HOME/.custom.config ]]; then
    while IFS='= ' read -r _key _value; do
        [[ ${_key^^} == BIRTHDATE ]] && _days_alive_birthdate=${_value%$'\r'}
    done < "$HOME/.custom.config"
    unset _key _value

    if [[ $_days_alive_birthdate =~ ^[0-9]{8}$ ]]; then
        _days_alive_civil "${_days_alive_birthdate:0:4}" "${_days_alive_birthdate:4:2}" "${_days_alive_birthdate:6:2}"
        _days_alive_birth=$_days_alive_n
        _days_alive_today=
        _days_alive_update
        # Starship calls this function before each prompt. If your ~/.bashrc
        # already sets its own, the count still updates whenever a shell starts;
        # call _days_alive_update from your function to keep it current.
        if [[ -z ${starship_precmd_user_func-} || $starship_precmd_user_func == _days_alive_update ]]; then
            starship_precmd_user_func=_days_alive_update
        fi
    fi
    unset _days_alive_birthdate
fi
