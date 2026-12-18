#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd -P)
codex_home=${CODEX_HOME:-"$HOME/.codex"}
skills_home="$HOME/.cc-switch/skills"

link_config() {
    local src=$1 dest=$2
    if [[ -L "$dest" && "$src" -ef "$dest" ]]; then
        printf '已安装 %s\n' "$dest"
        return
    fi
    if [[ -e "$dest" || -L "$dest" ]]; then
        printf '目标已存在，保留原内容 %s\n' "$dest" >&2
        return 1
    fi
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    printf '已链接 %s -> %s\n' "$dest" "$src"
}

# 无参数时安装用户规则和全部技能。指定名称时只安装对应项。
if (( $# == 0 )); then
    set -- AGENTS.md
    for entry in "$root"/skills/*/SKILL.md; do
        [[ -f "$entry" ]] || continue
        set -- "$@" "$(basename "$(dirname "$entry")")"
    done
fi
for name in "$@"; do
    if [[ "$name" == AGENTS.md ]]; then
        link_config "$root/codex/AGENTS.md" "$codex_home/AGENTS.md"
    elif [[ "$name" =~ ^[a-z0-9][a-z0-9-]*$ && -f "$root/skills/$name/SKILL.md" ]]; then
        link_config "$root/skills/$name" "$skills_home/$name"
    else
        printf '未知配置 %s\n' "$name" >&2
        exit 1
    fi
done
