#!/usr/bin/env bash
# Codex のコンテキスト関連ファイルのサイズ一覧
# ファイルごとの行数・バイト数という事実のみを出力する（日本語は 1 文字 3 バイト）。
# token 推定・「自動ロード合計」は出力しない。Skill は description だけが毎セッション載り、
# 本文は起動時に読まれるため、本文の合計は起動時の読込量を表さない。
# Usage: scripts/context-audit.sh [project-dir]

set -euo pipefail

PROJECT_DIR="${1:-.}"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
KNOWLEDGE_DIR="$HOME/obsidian-vault/RESOURCES/AI_KNOWLEDGE"

measure_file() {
  local label="$1" path="$2"
  if [[ -f "$path" ]]; then
    printf "  %-44s %5d lines  %7d bytes\n" "$label" "$(wc -l < "$path")" "$(wc -c < "$path")"
  else
    printf "  %-44s %s\n" "$label" "(not found)"
  fi
}

measure_tree() {
  local label="$1" path="$2"
  if [[ -d "$path" ]]; then
    local files bytes
    files=$(find "$path" -type f -name '*.md' 2>/dev/null | wc -l)
    bytes=$(find "$path" -type f -name '*.md' -exec cat {} + 2>/dev/null | wc -c)
    printf "  %-44s %5d files  %7d bytes\n" "$label" "$files" "$bytes"
  else
    printf "  %-44s %s\n" "$label" "(not found)"
  fi
}

echo "=== Codex Context File Inventory ==="
echo ""

echo "[Instructions]"
measure_file "Global ($CODEX_HOME/AGENTS.md)" "$CODEX_HOME/AGENTS.md"
global_real=$(realpath "$CODEX_HOME/AGENTS.md" 2>/dev/null || true)
project_real=$(realpath "$PROJECT_DIR/AGENTS.md" 2>/dev/null || true)
if [[ -n "$project_real" && "$project_real" != "$global_real" ]]; then
  measure_file "Project (AGENTS.md)" "$PROJECT_DIR/AGENTS.md"
fi
echo ""

echo "[Skills] (SKILL.md total / frontmatter description)"
if [[ -d "$CODEX_HOME/skills" ]]; then
  while IFS= read -r skill; do
    name=$(basename "$(dirname "$skill")")
    desc_bytes=$(awk '
      NR == 1 && /^---$/ { infm = 1; next }
      infm && /^---$/ { exit }
      infm && /^description:/ { cap = 1; sub(/^description:[ ]*/, ""); print; next }
      cap && /^[A-Za-z_-]+:/ { cap = 0 }
      cap { print }
    ' "$skill" | wc -c)
    printf "  %-30s %5d lines  %7d bytes  (desc %4d bytes)\n" \
      "$name" "$(wc -l < "$skill")" "$(wc -c < "$skill")" "$desc_bytes"
  done < <(find "$CODEX_HOME/skills" -mindepth 2 -maxdepth 3 -name SKILL.md | sort)
fi
echo ""

echo "[Memory] (generated state: audit only, do not edit)"
measure_tree "Codex memories" "$CODEX_HOME/memories"
echo ""

echo "[Knowledge] (referenced on demand)"
measure_tree "Obsidian AI_KNOWLEDGE" "$KNOWLEDGE_DIR"
