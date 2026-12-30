#!/bin/bash
# Checks whether this Mac is ready to connect Claude Code to Edits.
# Read-only. It never reads or prints the access token.
ok=0; todo=0
pass() { printf 'ok    %s\n' "$1"; ok=$((ok + 1)); }
need() { printf 'todo  %s\n' "$1"; todo=$((todo + 1)); }

if [ "$(uname -s)" != "Darwin" ]; then
  need "Edits for desktop runs on macOS only"
  exit 1
fi

version="$(sw_vers -productVersion)"
major="${version%%.*}"; rest="${version#*.}"; minor="${rest%%.*}"
if [ "$major" -gt 15 ] || { [ "$major" -eq 15 ] && [ "${minor:-0}" -ge 1 ]; }; then
  pass "macOS $version"
else
  need "macOS $version is too old, 15.1 or later is needed"
fi

if [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = "1" ]; then
  pass "Apple silicon"
else
  need "Edits needs an Apple silicon Mac"
fi

app=""
for candidate in "/Applications/Edits.app" "$HOME/Applications/Edits.app"; do
  [ -d "$candidate" ] && app="$candidate" && break
done
if [ -n "$app" ]; then
  pass "Edits $(defaults read "$app/Contents/Info" CFBundleShortVersionString 2>/dev/null) installed"
else
  need "install Edits from https://edits.instagram.com/desktop/"
fi

if pgrep -f "Edits.app/Contents/MacOS/" >/dev/null 2>&1; then
  pass "Edits is running"
else
  need "open Edits and sign in"
fi

if command -v claude >/dev/null 2>&1; then
  pass "Claude Code installed"
  # Only the server name is tested. The output is never shown.
  if claude mcp list 2>/dev/null | grep -q '^edits:'; then
    pass "MCP server 'edits' is registered"
  else
    need "in Edits: Settings > Automation > Enable Automation Server, then run the copied Claude Code command yourself"
  fi
else
  need "install Claude Code"
fi

printf '\n%s ready, %s to do\n' "$ok" "$todo"
[ "$todo" -eq 0 ]
