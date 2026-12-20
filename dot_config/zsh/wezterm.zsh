
__wezterm_set_user_var() {
  if command -v base64 >/dev/null 2>&1 ; then
    if [[ -z "${TMUX}" ]] ; then
      printf "\033]1337;SetUserVar=%s=%s\007" "$1" "$(echo -n "$2" | base64)"
    else
      printf "\033Ptmux;\033\033]1337;SetUserVar=%s=%s\007\003\\" "$1" "$(echo -n "$2" | base64)"
    fi
  fi
}

if [[ -f /etc/os-release ]]; then
  . /etc/os-release
  distro_id="${ID:-linux}"
  distro_like="${ID_LIKE:-}"
  __wezterm_set_user_var "distro_id" "${distro_id}"
  __wezterm_set_user_var "distro_like" "${distro_like}"
fi
__wezterm_preexec() {
    local cmd_name="${1%% *}"

    if [[ -n "$cmd_name" && "$cmd_name" != "history" ]]; then
        __wezterm_set_user_var "remote_proc" "$cmd_name"
    fi
}

__wezterm_precmd() {
    __wezterm_set_user_var "remote_proc" "zsh"
    printf "\033]7;file://%s%s\033\\" "${HOST}" "${PWD}"
}
