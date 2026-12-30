#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "${SRC}/SKILL.md" ]]; then
  echo "[ERROR] 未找到 SKILL.md，请先完整解压 zip 后再运行本脚本。" >&2
  exit 1
fi

install_to() {
  local dest="$1"
  local label="$2"
  mkdir -p "${dest}/references"
  cp -f "${SRC}/SKILL.md" "${dest}/SKILL.md"
  if [[ -f "${SRC}/references/templates.md" ]]; then
    cp -f "${SRC}/references/templates.md" "${dest}/references/templates.md"
  fi
  echo "[OK] 已安装到 ${label}: ${dest}"
}

echo "================================================"
echo "  Workspace Hygiene Skill 一键安装 (macOS/Linux)"
echo "================================================"
echo

install_to "${HOME}/.agents/skills/workspace-hygiene" "通用 Agent (~/.agents/skills)"

if [[ -d "${HOME}/.claude" ]]; then
  install_to "${HOME}/.claude/skills/workspace-hygiene" "Claude Code (~/.claude/skills)"
fi

echo
echo "安装完成！重启或新开对话即可生效。"
echo '上手第一句示例："按 workspace-hygiene 规范帮我整理当前工作区，先给方案再动文件。"'
