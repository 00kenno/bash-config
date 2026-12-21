export LANG=ja_JP.UTF-8
export LC_ALL=ja_JP.UTF-8

export TEXMFHOME="$HOME/texmf"
alias cdtex='cd $TEXMFHOME/tex/latex/'

git config --global core.quotepath false

# ビジュアルベル（画面フラッシュ）とビープ音を完全に無効化
bind 'set bell-style none'
bind 'set show-all-if-ambiguous on'

# ==========================================
# Windowsネイティブ環境でのコマンド実行ラッパー
# ==========================================
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
    # Windows (Git Bash) 環境用
    runoncmd() {
        # 渡されたすべての引数（$*）を文字列として cmd.exe に渡す
        env -u LANG -u LC_ALL cmd.exe //c "chcp 932 > NUL && $*"
    }
else
    # Linux / Mac 環境用（そのまま実行）
    runoncmd() {
        eval "$*"
    }
fi

# ==========================================
# コマンドエイリアス・関数群
# ==========================================
t() {
    if [ -z "$1" ]; then
        echo "エラー: コンパイルするファイルを指定してください。"
        return 1
    fi
    # runoncmd を呼び出して LaTeX コンパイルを実行
    runoncmd "latexmk -lualatex -interaction=nonstopmode -pvc -auxdir=auxfiles/ $1"
}

f() {
    local dir="${1:-.}"
    local target

    target=$(fd -H --base-directory "$dir" | fzf)

    [ -z "$target" ] && return

    local full="$dir/$target"
    if [ -d "$full" ]; then
        cd "$full"
    else
        cd "$(dirname "$full")"
    fi
}

e() {
    # 1. 引数が空なら "." にする
    local target="${1:-.}"

    # 2. すべての "/" を "\" に置換する
    target="${target//\//\\}"

    # 3. 末尾に "\" があれば削除する
    target="${target%\\}"

    runoncmd "explorer $target"
}

alias q='exit'
alias winoff='shutdown -s -t 0'
alias winre='shutdown -r -t 0'
alias winhib='shutdown -h'

alias tusdraw='cd ~/tus-b3-second/drawing'