# equivalent of BASH_ENV
zshenv.init() {
  setopt KSH_ARRAYS SOURCE_TRACE
  setopt extendedglob nomatch notify
}
zshenv.init

msg() {
    local -i s=${2:-$?}
    echo "${1:-$funcstack}"
    return $s
} >&2

fn.fqpn() {
    zmodload zsh/parameter || return $(msg "$funcstack could not zmodload zsh/parameter")
    local name=${1:?missing function name}
    local file=${functions_source[$name]}
    [[ -n $file ]] || return $(msg "$funcstack: '$name' missing file '$file'?")
    print -r -- "${file:a}"
}
fn.folder() {  print -r -- ${$(fn.fqpn "${1:?missing function name}"):h}; }

source.fqpn() {
    zmodload zsh/parameter || return $(msg "$funcstack could not zmodload zsh/parameter")
    local file=${${funcfiletrace[1]:?no caller}%:*}
    [[ -n $file ]] || return $(msg "$funcstack: '$name' missing file '$file'?")
    print -r -- "${file:a}"
}
source.folder() { print -r -- ${$(source.fqpn  "${1:?missing source name}"):h}; }

zshenv.predicates() {
    # general pattern for predicates: function ${type}\? ...; alias "${type}?=noglob ${type}?"
    () {
        local thing; for thing in "$@"; do
                         function "${thing}?" {
                             local key=${1:?missing key}
                             local plural="${funcstack%\?}s" ## remove trailing \? and add `s`, e.g. `command?` |> `commands`
                             eval '(( ${+'"$plural"'[$key]} ))' ## lookup the thing by key, O(1). eval sucks.
                         }

                         aliases[${thing}?]="noglob ${thing}?"
                     done
    } command builtin function alias resword
}
zshenv.predicates

function callable\? {
    whence -- "${1:?missing verb}" &>/dev/null
}
alias 'callable?=noglob callable?'

function fn\? { function? ${1:?missing function name}; }
alias 'fn?=noglob fn?'

function 'sourced?' {
    local file=${1:?missing filename}
    (( ${+sourced_files[${file:a}]} ))
}
alias 'sourced?=noglob sourced?'


map() {
    local verb="${1:?missing verb}"
    callable? $verb || return $(msg "verb '$verb' is not callable?")
    # typeset -p verb >&2
    local a; for a in "${@:2}"; do "$verb" "$a" || true; done
}




zshenv.zmodload() {
    zmodload zsh/parameter
}
zshenv.zmodload



zshenv.path() {
    typeset -gU path
    path=( "${^@}"(N/) \
                  ~/.blood/bin(N/) \
                  ~/.local/bin(N/) \
                  ~/.cargo/bin(N/) \
                  ~/go/bin(N/) \
                  ~/Applications(N/) \
                  /home/linuxbrew/.linuxbrew/{s,}bin(N/) \
                  ~/opt/*/current/bin(N/) \
                  ~/.local/share/uv/tools/*/bin(N/) \
                  # expand symlink to this file to find associated bin/
                  "${${(%):-%x}:A:h:h}/bin" \
                  "${^path[@]}"(N/) )
}
zshenv.path

_zshenv.autoload() {
    declare -gU fpath
    fpath=( "${^@}"(N/) $fpath(N/) )
    for d in "$@"; do
        for file in ${d}/*.zsh(N.); do
            ln -sf -- "${file:t}" "${file:r}"
            autoload -Uz "${file:t:r}"
        done        
    done
}

zshenv.autoload() {
    _$funcstack ~/.local/share/zsh/functions
}
zshenv.autoload

