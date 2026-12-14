set fish_greeting ""

set -g fish_key_bindings fish_vi_key_bindings
fish_vi_key_bindings insert
set -gx EDITOR nvim
set -gx XDG_CONFIG_HOME $HOME/.config

fish_add_path ~/.local/bin/
fish_add_path ~/.local/bin/blender-workflow/

source ~/.config/lf/lfcd.fish

# set lf as lfcd
if type -q lf; and type -q lfcd
    alias lf "lfcd"
    # alias lf "y"
end


if type -q ranger
  alias r "ranger-cd"
end

if type -q eza
  alias ll "eza -l -g --icons"
  alias lla "ll -a"
end

if type -q Unity\ Hub
  alias unity-hub "Unity\ Hub"
end

# for mode in (bind -L)
#     bind -M $mode ctrl-f fzf_change_directory # Bind for peco change directory to Ctrl+F
# end
# bind for insert and default mode 
bind -M insert ctrl-f fzf_change_directory
bind ctrl-f fzf_change_directory
# bind ctrl-s fish_test

# -M bind to vim insert mode
bind -M insert ctrl-space 'forward-char'

if status is-interactive
    set -gx FZF_CTRL_R_OPTS "--with-nth 3.. --bind 'alt-t:change-with-nth(2..|1,3..|3..)'"
    fzf --fish | FZF_CTRL_T_COMMAND= FZF_ALT_C_COMMAND= source
end

stty discard undef

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

starship init fish | source


# Added by Antigravity CLI installer
set -gx PATH "/home/odezzshog/.local/bin" $PATH

# opencode
fish_add_path /home/odezzshog/.opencode/bin
