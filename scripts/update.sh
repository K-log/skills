#!/bin/bash
# Update the nbd skills on every harness on this machine. Claude Desktop has no command: click Update on the marketplace.

claude plugin marketplace update k-log-skills && claude plugin update nbd@k-log-skills
command -v copilot >/dev/null && copilot plugin marketplace update k-log-skills && copilot plugin update nbd@k-log-skills

agents=()
{ command -v pi >/dev/null || [ -d ~/.pi/agent ]; } && agents+=(-a pi)
{ command -v codex >/dev/null || [ -d ~/.codex ]; } && agents+=(-a codex)
{ command -v gemini >/dev/null || [ -d ~/.gemini ]; } && agents+=(-a gemini-cli)
{ command -v opencode >/dev/null || [ -d ~/.config/opencode ]; } && agents+=(-a opencode)
{ command -v hermes >/dev/null || [ -d ~/.hermes ]; } && agents+=(-a hermes-agent)

if [ "${#agents[@]}" -gt 0 ] && command -v npx >/dev/null; then
    npx skills@latest update -g -y
    npx skills@latest add k-log/skills -g -y "${agents[@]}" </dev/null
    # Claude Code loads these skills from the nbd plugin. Remove the links that npx adds, or Claude Code loads each skill two times.
    npx skills@latest remove -g -a claude-code -y -s $(jq -r '.skills[] | split("/")[-1]' "$(dirname "$0")/../.claude-plugin/plugin.json")
fi

echo "Claude Desktop: Customize > Plugins > k-log-skills > Update."
echo "Restart Claude Code to load the new skills."
