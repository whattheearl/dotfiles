[[ $- != *i* ]] && return

# MODELS_TEXT_SMALL:    google/gemini-3.5-flash-lite	openai/gpt-5.4-nano     qwen/qwen3-coder
# MODELS_TEXT_MEDIUM:   google/gemini-3.8-flash		openai/gpt-5.4-mini	anthropic/claude-sonnet-5.5
# MODELS_TEXT_LARGE:    google/gemini-4-argon 		openai/gpt-5.4-pro  	anthropic/claude-opus-5.5
MODEL_TEXT_LARGE="google/gemini-4-neon" #anthropic/claude-opus-5.5
MODEL_TEXT_MEDIUM="deepseek/deepseek-v4.1-flash-1214"
MODEL_TEXT_SMALL="google/gemini-3.5-flash-lite"

# prompt
HISTCONTROL=ignoredups
HISTFILESIZE=20000
HISTSIZE=10000
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"
shopt -s histappend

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
alias h="harness"
alias j="node ~/wte/jobs/main.js"
alias jc="j cover-letter"
alias jd="j detail"
alias jdq="j question"
alias jr="j resume"
alias l="ls -F"
alias lg="lazygit"
alias nn="~/notes/scripts/newnote.sh"
alias q="ai text -m ${MODEL_TEXT_MEDIUM} --status"
alias ql="ai text -l"
alias qq="ai text -m ${MODEL_TEXT_LARGE} --status"
alias pi="bash /home/jon/.pi/agent/bin/pi"
alias record-screen='ffmpeg -f x11grab -framerate 30 -i :0.0 -vf scale=-2:720 -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p $(date -Isec | tr ":" "-").mp4'
alias record-selection='ffmpeg -f x11grab -framerate 30 $(slop -o -f "-video_size %wx%h -i :0.0+%x,%y") -vf scale=-2:720 -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p $(date -Isec | tr ":" "-").mp4'
alias rss="node ~/wte/rss/main.ts"
alias sb="source ~/.bashrc"
alias skb="setxkbmap -option caps:escape && setxkbmap -option altwin:swap_alt_win"
alias v="nvim"
alias vb="nvim +21 ~/.bashrc"
alias ve="nvim -c \"normal '0'\""
alias vn="nvim ~/.config/nvim/init.lua"
alias vt="nvim ~/wte/notes/todo.md"

# functions
parse_git_branch() {
    local branch=$(git branch --show-current 2> /dev/null)
    # some color escape issue when parsed by echo i think saw a solution with ysap but too lazy to check
    [[ ! -z $branch ]] && echo " $branch"
}

agent() {
    bwrap \
        --unshare-all \
        --clearenv \
        --share-net \
        --die-with-parent \
        --setenv PATH $PATH \
        --setenv HOME $HOME \
        --setenv TERM $TERM \
        --ro-bind /etc /etc \
        --ro-bind /lib /lib \
        --ro-bind /usr /usr \
        --ro-bind-try /lib64 /lib64 \
        --proc /proc \
        --dev /dev \
        --tmpfs /tmp \
        --tmpfs /dev/shm \
        --ro-bind $HOME/.ripgreprc $HOME/.ripgreprc \
        --ro-bind $HOME/.bashrc $HOME/.bashrc \
        --ro-bind $HOME/.config/nvim $HOME/.config/nvim \
        --bind $HOME/.pi $HOME/.pi \
        --bind $HOME/.harness $HOME/.harness \
        --bind $HOME/wte/agent $HOME/wte/agent \
        --bind $HOME/wte/harness $HOME/wte/harness \
        --bind $PWD /sbx/"$(basename $PWD)" \
        --chdir /sbx/"$(basename $PWD)" \
        bash -c "OPENAI_BASE_URL=https://openrouter.ai/api/v1 OPENAI_API_KEY=$OPENROUTER node $HOME/wte/agent/main.ts $@"
}

function sbx() {
    bwrap \
        --unshare-all \
        --clearenv \
        --share-net \
        --die-with-parent \
        --setenv HOME $HOME \
        --setenv PATH $PATH \
        --setenv TERM $TERM \
        --ro-bind /etc /etc \
        --ro-bind /lib /lib \
        --ro-bind /usr /usr \
        --ro-bind-try /lib64 /lib64 \
        --proc /proc \
        --dev /dev \
        --tmpfs /tmp \
        --tmpfs /dev/shm \
        --ro-bind $HOME/.ripgreprc $HOME/.ripgreprc \
        --ro-bind $HOME/.bashrc $HOME/.bashrc \
        --bind $HOME/.pi $HOME/.pi \
        --bind $HOME/.harness $HOME/.harness \
        --bind $HOME/wte/agent $HOME/wte/agent \
        --bind $HOME/wte/harness $HOME/wte/harness \
        --bind $PWD /sbx/"$(basename $PWD)" \
        --chdir /sbx/"$(basename $PWD)" \
        bash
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

