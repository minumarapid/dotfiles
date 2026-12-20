alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

mkcd() {
  mkdir -p "$1" && cd "$1"
}

rpp() {
  local out_file="${1%.*}"
  g++ "$1" -o "$out_file" && "./$out_file"
}

poj() {
  local out_file="${1%.*}"
  g++ "$1" -o "$out_file" && "./$out_file"
}
