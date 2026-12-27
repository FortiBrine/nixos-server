function fish_prompt
    set -l login_color green
    set -l prompt_symbol '$'
    if fish_is_root_user
        set login_color red
        set prompt_symbol '#'
    end

    printf '╭─%s%s@%s %s%s%s\n' \
        "$(set_color --bold $login_color)" "$USER" "$hostname" \
        "$(set_color --bold blue)" "$(prompt_pwd --dir-length=0)" "$(set_color --reset)"
    printf '╰─%s%s%s ' "$(set_color --bold white)" $prompt_symbol "$(set_color --reset)"
end

function fish_right_prompt
    set -l last_status $status
    if test $last_status -ne 0
        printf '%s↵ %s%s' "$(set_color red)" $last_status "$(set_color --reset)"
    end
end
