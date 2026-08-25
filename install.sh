#!/usr/bin/env bash
# install.sh — install Synaptic Transmission into every agent found on this machine.
# Agent-agnostic: detects Hermes, Claude Code, and Codex skill dirs and installs into each.
# Usage:  ./install.sh
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENGINE_DIR="$KIT_DIR/engine"
echo "📌 Synaptic Transmission at: $KIT_DIR"
echo "📌 Engine at: $ENGINE_DIR"

# ── 1. Install wiki ──────────────────────────────────────────────────────────
WIKI_TARGET="$HOME/.synaptic/wiki"
echo ""
echo "[1/4] Installing wiki -> $WIKI_TARGET"
mkdir -p "$WIKI_TARGET"
cp -r "$ENGINE_DIR/wiki/"* "$WIKI_TARGET/"
echo "      Done. $(ls "$WIKI_TARGET" | wc -l | tr -d ' ') domains installed."

# ── 2. Detect agent skill directories ────────────────────────────────────────
TARGETS=()
[[ -d "$HOME/.hermes" ]] && TARGETS+=("$HOME/.hermes/skills")
[[ -d "$HOME/.claude" ]] && TARGETS+=("$HOME/.claude/skills")
[[ -d "$HOME/.codex"  ]] && TARGETS+=("$HOME/.codex/skills")
if [[ ${#TARGETS[@]} -eq 0 ]]; then
  echo "⚠  no agent dirs found (~/.hermes, ~/.claude, ~/.codex). Installing to ~/.claude/skills as default."
  TARGETS+=("$HOME/.claude/skills")
fi

# ── 3. Install engine skills + synaptic skills into each agent ───────────────
echo ""
echo "[2/4] Installing skills"
for dir in "${TARGETS[@]}"; do

  # Orchestrator (master skill)
  mkdir -p "$dir/swe-foundations/agentic-swe-master"
  cp "$ENGINE_DIR/skills/orchestrator/agentic-swe-master/SKILL.md" \
     "$dir/swe-foundations/agentic-swe-master/SKILL.md"
  echo "  ✓ agentic-swe-master -> $dir/swe-foundations/agentic-swe-master"

  # Domain skills (swe-foundations)
  for skill_dir in "$ENGINE_DIR/skills/swe-foundations/"/*/; do
    skill_name="$(basename "$skill_dir")"
    mkdir -p "$dir/swe-foundations/$skill_name"
    cp "$skill_dir/SKILL.md" "$dir/swe-foundations/$skill_name/SKILL.md"
    echo "  ✓ swe-foundations/$skill_name -> $dir/swe-foundations/$skill_name"
  done

  # Domain skills (mlops)
  for skill_dir in "$ENGINE_DIR/skills/mlops/"/*/; do
    skill_name="$(basename "$skill_dir")"
    mkdir -p "$dir/mlops/$skill_name"
    cp "$skill_dir/SKILL.md" "$dir/mlops/$skill_name/SKILL.md"
    echo "  ✓ mlops/$skill_name -> $dir/mlops/$skill_name"
  done

  # Synaptic-specific skills
  mkdir -p "$dir/synaptic"
  cp "$KIT_DIR/skills/synaptic/SKILL.md" "$dir/synaptic/SKILL.md"
  echo "  ✓ synaptic skill -> $dir/synaptic"

  mkdir -p "$dir/explain-diff-html"
  cp "$KIT_DIR/skills/explain-diff-html/SKILL.md" "$dir/explain-diff-html/SKILL.md"
  echo "  ✓ explain-diff-html skill -> $dir/explain-diff-html"

done

# ── 4. Export env vars so scaffold.sh / graphizer / skills are findable ───────
echo ""
echo "[3/4] Setting environment variables"
SHELL_RC="$HOME/.zshrc"; [[ "${SHELL:-}" == *bash* ]] && SHELL_RC="$HOME/.bashrc"

LINE_ROOT="export SYNAPTIC_ROOT=\"$KIT_DIR\""
LINE_WIKI="export SYNAPTIC_WIKI_ROOT=\"$WIKI_TARGET\""

grep -qsF "$LINE_ROOT" "$SHELL_RC" 2>/dev/null || { echo "$LINE_ROOT" >> "$SHELL_RC"; echo "  ✓ set SYNAPTIC_ROOT in $SHELL_RC"; }
grep -qsF "$LINE_WIKI" "$SHELL_RC" 2>/dev/null || { echo "$LINE_WIKI" >> "$SHELL_RC"; echo "  ✓ set SYNAPTIC_WIKI_ROOT in $SHELL_RC"; }

# ── 5. Done ───────────────────────────────────────────────────────────────────
echo ""
echo "[4/4] Done."
cat <<EOF

════════════════════════════════════════════════════════
✓  Synaptic Transmission installed.

Start a project in any agent:
  1.  cd <your-project>
  2.  "$KIT_DIR/tools/scaffold.sh" .
  3.  node "$KIT_DIR/tools/graphizer.mjs" . --write
  4.  invoke the 'synaptic' skill and run G0–G6

  Non-interactive:
    scaffold.sh . --cheap-model claude-haiku-4-5 \\
                  --flagship-model claude-opus-4-5 \\
                  --router-skill coding-orchestrator \\
                  --budget 50000 --max-iters 10 \\
                  --explain-diff off

Restart your shell (or: source $SHELL_RC) so env vars are set.
════════════════════════════════════════════════════════
EOF
