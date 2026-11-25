function ssh-switch-agent-sock --description "Switch to an ssh-agent socket with fzf and set SSH_AUTH_SOCK"
    set -l sock (~/.dotfiles/extra/scripts/ssh-find-agent-sock --list | fzf --prompt "SSH_AUTH_SOCK> " --height 40% --select-1 --exit-0)
    or return 1
    set -gx SSH_AUTH_SOCK $sock
    echo "SSH_AUTH_SOCK=$SSH_AUTH_SOCK"
end
