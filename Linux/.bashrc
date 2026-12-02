# Define XDG paths with fallbacks
_confdir="${XDG_CONFIG_HOME:-$HOME/.config}/bash"
_datadir="${XDG_STATE_HOME:-$HOME/.local/state}/bash"

# Source configuration files from XDG directory
if [ -d "$_confdir" ]; then
    for f in bash_profile bashrc; do
        [ -f "$_confdir/$f" ] && . "$_confdir/$f"
    done
fi

# Move history file to XDG state directory
[ ! -d "$_datadir" ] && mkdir -p "$_datadir"
HISTFILE="$_datadir/history"

# Clean up variables
unset _confdir _datadir


