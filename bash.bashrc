# 以下是自定义内容

PS1='\n'
PS1+='\[\e[1;37m\]'
PS1+='\t '
PS1+='\[\e[1;31m\]'
PS1+='\u'
PS1+='\[\e[1;37m\]'
PS1+='@'
PS1+='\[\e[1;31m\]'
PS1+='\h '
PS1+='\[\e[1;36m\]'
PS1+='$PWD'
PS1+='\n'
PS1+='\[\e[1;31m\]'
PS1+='\$ '
PS1+='\[\e[0m\]'

alias diff="diff --color=auto"
alias grep="grep --color=auto"
alias ls="ls -F --color=auto"
alias la="ls -aF --color=auto"
alias ll="ls -alF --color=auto"
alias sudo="sudo "
alias tree="tree -C"
alias acme.sh="$HOME/.acme.sh/acme.sh"

ch() {
	: >"$HOME/.bash_history"
	history -c
	clear
}

export COLORTERM="truecolor"
# export EDITOR="/usr/bin/hx"
export TIME_STYLE="+%Y-%m-%d %H:%M:%S"

# fnm
if command -v fnm >/dev/null 2>&1; then
	eval "$(fnm env --use-on-cd --shell bash)"
fi

# uv
if command -v uv >/dev/null 2>&1; then
	eval "$(uv generate-shell-completion bash)"
	eval "$(uvx --generate-shell-completion bash)"
fi

xray-upgrade() {
	bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install --beta
}
