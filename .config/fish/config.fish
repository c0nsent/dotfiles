alias nv="sudo -E nvim"
alias memento="~/Programming/Mememto/build/release/memento"

if status is-interactive
# Commands to run in interactive sessions can go here
end

set -gx QT_QPA_PLATFORM 'wayland'
set -U fish_greeting
#set _JAVA_AWT_WM_NONREPARENTING 1

starship init fish | source
