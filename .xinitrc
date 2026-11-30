#!/bin/sh

xrandr
dbus-update-activation-environment --systemd DISPLAY

export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export SDL_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export XDG_SESSION_TYPE=x11

numlockx &
unclutter &
dex -a

xrdb -merge ~/.Xresources
exec i3

