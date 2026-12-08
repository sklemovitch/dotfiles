if [[ $- != *i* ]] ; then
	return
fi
if test -z "$XDG_RUNTIME_DIR"; then
    export XDG_RUNTIME_DIR=$(mktemp -d /tmp/$(id -u)-runtime-dir.XXX)
fi
export LIBSEAT_BACKEND=seatd
set -o vi
alias start-hyprland="dbus-launch --exit-with-session start-hyprland"
