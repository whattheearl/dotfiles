[[ $- != *i* ]] && return

# MODELS_TEXT_SMALL:    google/gemini-3.5-flash-lite openai/gpt-5.4-nano     qwen/qwen3-coder
# MODELS_TEXT_MEDIUM:   google/gemini-3.8-flash-preview           openai/gpt-5.4-mini anthropic/claude-sonnet-4.6
# MODELS_TEXT_LARGE:    google/gemini-4-argon openai/gpt-5.4-pro  anthropic/claude-opus-5.5
MODEL_TEXT_LARGE="google/gemini-4-neon" #anthropic/claude-opus-5.5
MODEL_TEXT_MEDIUM="deepseek/deepseek-v4.1-flash-1017"
MODEL_TEXT_SMALL="google/gemini-3.5-flash-lite"

# prompt
HISTCONTROL=ignoredups
HISTFILESIZE=20000
HISTSIZE=10000
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"
shopt -s histappend

#--- quick list
#---- alias
alias ai="~/wte/ai/dist/ai.mjs"
alias commit="ai commit -m ${MODEL_TEXT_MEDIUM}"
alias fd="fd --color=never"
alias ga="git add"
alias gb="git branch"
alias gba="git branch -a"
alias gc="git commit"
alias gca!="git add -A && git commit -m $(date -Iseconds) && git push"
alias gca="git commit --amend --verbose"
alias gco="git checkout"
alias gcom="git checkout master"
alias gl="git pull"
alias glo="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"
alias gp="git push"
alias gr="git reset"
alias gs="git status"
alias gsw="git switch"
alias gswd="git switch dev"
alias gswm="git switch master"
alias gwip="git commit -am 'WIP'; git push;"
alias j="node ~/wte/jobs/main.js"
alias jc="j cover-letter"
alias jd="j detail"
alias jdq="j question"
alias jr="j resume"
alias l="ls -F"
alias lg="lazygit"
alias nn="~/notes/scripts/newnote.sh"
alias q="ai text -m ${MODEL_TEXT_MEDIUM} --status"
alias qq="ai text -m ${MODEL_TEXT_LARGE} --status"
alias rss="node ~/wte/rss/main.ts"
alias sb="source ~/.bashrc"
alias skb="setxkbmap -option caps:escape && setxkbmap -option altwin:swap_alt_win"
alias v="vim"
alias vb="vim +21 ~/.bashrc"
alias vn="vim ~/.config/nvim/init.lua"
alias vt="vim ~/wte/notes/todo.md"
alias vv="vim -c \"normal '0'\""

# functions
parse_git_branch() {
    local branch=$(git branch --show-current 2> /dev/null)
    # some color escape issue when parsed by echo i think saw a solution with ysap but too lazy to check
    [[ ! -z $branch ]] && echo " $branch"
}

retry() {
    while ! $($@); do
        echo "Command $@ failed, retrying in 60 seconds..."
        sleep 60
    done
}

# envvars
export CHROME_BIN='/usr/bin/chromium'
export EDITOR=nvim
export HUSKY=0
export MANPAGER='nvim +Man!';
export OLLAMA_TELEMETRY_DISABLED=1
export PATH="$PATH:$HOME/wte/dotfiles/scripts:$HOME/.local/bin:$HOME/go/bin"
export PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"
export PS1="\w\[\033[0;32m\]\$(parse_git_branch)\[\033[0m\]\$ "
export RIPGREP_CONFIG_PATH=$HOME/.ripgreprc
[ -s "$HOME/.secrets" ] && source $HOME/.secrets

