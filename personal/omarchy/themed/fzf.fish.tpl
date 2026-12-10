# fzf colors for fish, rendered from the current Omarchy theme (replaces wallbash's fzf.dcol).
# Sourced by ~/.config/fish/conf.d/omarchy.fish; running shells reload it after a theme change.
set -gx FZF_DEFAULT_OPTS "--color=bg+:{{ selection }},bg:-1,fg:{{ foreground }},fg+:{{ bright_foreground }},hl:{{ accent }},hl+:{{ accent }},info:{{ yellow }},prompt:{{ accent }},pointer:{{ red }},marker:{{ green }},spinner:{{ magenta }},header:{{ blue }},border:{{ muted }},label:{{ foreground }},selected-bg:{{ lighter_background }}"
