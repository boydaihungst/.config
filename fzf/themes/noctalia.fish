set -l fzf_theme_opts "\
--color=bg+:#26343f
--color=bg:#080a0e
--color=spinner:#ffffff
--color=hl:#e55561
--color=fg:#bcc4c9
--color=header:#e55561
--color=info:#4fa6ed
--color=pointer:#ffffff
--color=marker:#bcc4c9
--color=fg+:#bcc4c9
--color=prompt:#4fa6ed
--color=hl+:#e55561
--color=selected-bg:#080a0e
--color=border:#4fa6ed
--color=label:#bcc4c9"

if set -q FZF_DEFAULT_OPTS[1]; and test -n "$FZF_DEFAULT_OPTS"
    set -Ux FZF_DEFAULT_OPTS "$FZF_DEFAULT_OPTS
$fzf_theme_opts"
else
    set -Ux FZF_DEFAULT_OPTS "$fzf_theme_opts"
end
