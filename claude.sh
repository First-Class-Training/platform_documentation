#!/usr/bin/env bash
# Launch Claude Code with the fc-brand plugin loaded, so brand skills (voice, visual identity,
# logo) are available while writing these docs.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# The fc-brand plugin lives in the control_plane_plugins repo. Use FC_BRAND_PLUGIN_DIR if set,
# else a control_plane_plugins checkout beside this repo or beside any folder above it.
# Exported so scripts run in the session find the same copy.
if [ -z "${FC_BRAND_PLUGIN_DIR:-}" ]; then
  dir="$REPO_ROOT"
  while [ "$dir" != "/" ]; do
    dir="$(dirname "$dir")"
    if [ -d "$dir/control_plane_plugins/plugins/fc-brand-plugin/brand" ]; then
      FC_BRAND_PLUGIN_DIR="$dir/control_plane_plugins/plugins/fc-brand-plugin"
      break
    fi
  done
fi

plugin_args=()
if [ -n "${FC_BRAND_PLUGIN_DIR:-}" ]; then
  export FC_BRAND_PLUGIN_DIR
  plugin_args+=(--plugin-dir "$FC_BRAND_PLUGIN_DIR")
else
  echo "claude.sh: fc-brand plugin checkout not found; set FC_BRAND_PLUGIN_DIR or install the plugin." >&2
fi

exec claude "${plugin_args[@]}" "$@"
