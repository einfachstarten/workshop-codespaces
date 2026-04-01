#!/bin/bash
set -e

echo "🔧 Workshop-Umgebung wird eingerichtet..."

# --- Claude Code ---
echo "📦 Installiere Claude Code..."
npm install -g @anthropic-ai/claude-code 2>/dev/null || echo "⚠️  Claude Code Installation fehlgeschlagen"

# --- Gemini CLI ---
echo "📦 Installiere Gemini CLI..."
npm install -g @google/gemini-cli 2>/dev/null || echo "⚠️  Gemini CLI Installation fehlgeschlagen"

# --- OpenCode ---
echo "📦 Installiere OpenCode..."
npm install -g open-code@latest 2>/dev/null || echo "⚠️  OpenCode Installation fehlgeschlagen"

# --- Codex CLI ---
echo "📦 Installiere Codex CLI..."
npm install -g @openai/codex 2>/dev/null || echo "⚠️  Codex CLI Installation fehlgeschlagen"

# --- Live Server für Preview ---
echo "📦 Installiere live-server..."
npm install -g live-server

# --- Git Config ---
git config --global init.defaultBranch main

# --- Starter-Projekt vorbereiten ---
cd /workspaces/workshop-codespaces
if [ ! -f index.html ]; then
    cp starter/* . 2>/dev/null || true
fi

# --- Live Server starten ---
echo "🚀 Starte Preview-Server auf Port 3000..."
nohup live-server --port=3000 --host=0.0.0.0 --no-browser --wait=500 . > /tmp/live-server.log 2>&1 &

echo ""
echo "✅ Workshop-Umgebung bereit!"
echo ""
echo "Verfügbare AI Tools:"
echo "  claude    — Anthropic Claude Code"
echo "  gemini    — Google Gemini CLI"
echo "  opencode  — Open Source AI Coding"
echo "  codex     — OpenAI Codex CLI"
echo ""
echo "Preview: Port 3000 (öffnet sich automatisch)"
echo ""
