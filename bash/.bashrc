#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

pokemon-colorscripts -r -s --no-title

# NVM - Node Version Manager
source /usr/share/nvm/init-nvm.sh

# Man pages
export MANPAGER='nvim +Man!'

# Cursor theme
export XCURSOR_THEME='default'

#
export XDG_CONFIG_DIR=~/.config
export XDG_CONFIG_HOME=~/.config
export QT_QPA_PLATFORMTHEME=qt6ct
export GTK_THEME=Adwaita:dark
export SDL_AUDIO_DRIVER=pipewire

# Multilanguage keyboard
export GTK_IM_MODULE='fcitx'
export QT_IM_MODULE='fcitx'
export SDL_IM_MODULE='fcitx'
export XMODIFIERS='@im=fcitx'

export EDITOR=nvim

# `ls` colors
eval $(dircolors --sh)

alias ytdlp=yt-dlp
alias btctl=bluetoothctl
alias ff=fastfetch
alias rec1="ffmpeg -f alsa -i default -f x11grab -framerate 60 -video_size 1920x1080 -i :0.0        -ac 2 ~/Videos/$(date '+%Y-%m-%d_%H-%M-%S').mp4"
alias rec2="ffmpeg -f alsa -i default -f x11grab -framerate 60 -video_size 1920x1080 -i :0.0+1920,0 -ac 2 ~/Videos/$(date '+%Y-%m-%d_%H-%M-%S').mp4"
alias nv=nvim
alias v=vim
alias ocd=openocd
alias grep='grep --color=auto'
alias ls='ls --color=auto'
alias dlmp3="sudo yt-dlp -t mp3 --extractor-args 'youtube:player_js_version=actual'"
alias dlmp4="yt-dlp -t mp4"
alias mpv="mpv --audio-device=pipewire"
alias fix="xrandr --output HDMI-0 --primary --mode 1920x1080 --rate 180.00 --output DP-1 --right-of HDMI-0 --mode 1920x1080 --rate 60.00"

PS1='\n┏[\[\033[1;93m\]\u\[\033[0m\]]\n┗[\[\033[1;91m\]\W\[\033[0m\]] » '
