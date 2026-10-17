#!/usr/bin/env bash
# Nativ Skills installer
#
#   ./scripts/install.sh              Install everything globally (~/.claude/skills) on this machine
#   ./scripts/install.sh --project    Fetch upstream-only skills into this repo's .claude/skills (used by the SessionStart hook)
#   ./scripts/install.sh --update     Refresh the vendored skills in this repo from their upstream sources
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDORED_DIR="$REPO_DIR/.claude/skills"
GLOBAL_DIR="$HOME/.claude/skills"

# Skills whose source repo publishes no license: never copied into this repo, always fetched from upstream.
UPSTREAM_ONLY=(
  "vercel-labs/agent-skills|vercel-react-best-practices web-design-guidelines vercel-composition-patterns deploy-to-vercel"
  "remotion-dev/skills|remotion-best-practices remotion-create remotion-captions remotion-markup remotion-render remotion-docs remotion-interactivity remotion-maps remotion-multimedia remotion-saas remotion-studio remotion-upgrade"
)

# Vendored skills (MIT / Apache-2.0) and where they come from. Used by --update.
VENDORED=(
  "vercel-labs/skills|find-skills"
  "anthropics/skills|frontend-design skill-creator mcp-builder webapp-testing web-artifacts-builder canvas-design theme-factory algorithmic-art doc-coauthoring"
  "obra/superpowers|using-superpowers brainstorming writing-plans executing-plans systematic-debugging test-driven-development verification-before-completion requesting-code-review receiving-code-review subagent-driven-development dispatching-parallel-agents writing-skills"
  "nextlevelbuilder/ui-ux-pro-max-skill|ui-ux-pro-max design brand banner-design design-system ui-styling slides"
  "coreyhaines31/marketingskills|copywriting copy-editing content-strategy social ad-creative ads seo-audit ai-seo marketing-psychology marketing-plan marketing-ideas cro launch emails cold-email pricing offers video image"
  "supabase/agent-skills|supabase supabase-postgres-best-practices"
  "haidrrrry/claude-remotion-skill|remotion-motion-graphics"
  "heygen-com/hyperframes|hyperframes hyperframes-animation hyperframes-audio hyperframes-cli hyperframes-core hyperframes-creative hyperframes-keyframes hyperframes-registry hyperframes-studio media-use embedded-captions faceless-explainer figma general-video motion-graphics music-to-video pr-to-video product-launch-video remotion-to-hyperframes slideshow talking-head-recut"
)

# add_skills <target-dir> <entry...>: installs each "repo|skills" entry, skipping skills already present.
add_skills() {
  local target="$1"; shift
  local entry repo names missing s
  for entry in "$@"; do
    repo="${entry%%|*}"; names="${entry#*|}"; missing=()
    for s in $names; do [ -f "$target/$s/SKILL.md" ] || missing+=("$s"); done
    [ ${#missing[@]} -eq 0 ] && continue
    echo "→ $repo: ${missing[*]}"
    local args=(); for s in "${missing[@]}"; do args+=(-s "$s"); done
    if [ "$target" = "$GLOBAL_DIR" ]; then
      npx -y skills@latest add "$repo" -g -a claude-code -y --copy "${args[@]}" >/dev/null
    else
      (cd "$(dirname "$(dirname "$target")")" && npx -y skills@latest add "$repo" -a claude-code -y --copy "${args[@]}" >/dev/null)
    fi
  done
}

case "${1:-}" in
  --project)
    add_skills "$VENDORED_DIR" "${UPSTREAM_ONLY[@]}"
    ;;
  --update)
    tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
    for entry in "${VENDORED[@]}"; do
      repo="${entry%%|*}"; args=(); for s in ${entry#*|}; do args+=(-s "$s"); done
      echo "↻ $repo"
      HOME="$tmp" npx -y skills@latest add "$repo" -g -a claude-code -y --copy "${args[@]}" >/dev/null
    done
    for d in "$tmp/.claude/skills"/*/; do
      n="$(basename "$d")"; rm -rf "${VENDORED_DIR:?}/$n"; cp -r "$d" "$VENDORED_DIR/$n"
    done
    echo "Vendored skills refreshed. Review with: git diff --stat"
    ;;
  "")
    mkdir -p "$GLOBAL_DIR"
    for d in "$VENDORED_DIR"/*/; do
      n="$(basename "$d")"
      [ -L "${d%/}" ] && continue
      rm -rf "${GLOBAL_DIR:?}/$n"; cp -r "$d" "$GLOBAL_DIR/$n"
    done
    add_skills "$GLOBAL_DIR" "${UPSTREAM_ONLY[@]}"
    echo "Done: $(ls "$GLOBAL_DIR" | wc -l | tr -d ' ') skills in $GLOBAL_DIR"
    ;;
  *)
    echo "Usage: $0 [--project | --update]" >&2; exit 1
    ;;
esac
