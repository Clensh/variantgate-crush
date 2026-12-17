# VariantGate for Crush: a person approves each shell command, file change,
# web fetch, subagent and MCP tool call. Anything but a yes blocks it.
# Installed with `crush plugin install Clensh/variantgate-crush`; remove it
# with `crush plugin uninstall Clensh/variantgate-crush`. The hook command is
# the one `variantgate setup crush` writes, so Crush runs it once if you have
# both. Guide: https://variantgate.com/docs/integrations/crush
hook add PreToolUse \
  --name variantgate \
  --timeout 150 \
  --command 'case "$CRUSH_TOOL_NAME" in view|ls|glob|grep|todos|job_list|job_output|crush_info|crush_logs|lsp_call_hierarchy|lsp_definition|lsp_diagnostics|lsp_references|lsp_symbols|lsp_restart) exit 0 ;; esac; command -v node >/dev/null 2>&1 || { echo "VariantGate: Node.js was not found, so this call was blocked. Install Node.js 20 or later." >&2; exit 2; }; npx -y https://variantgate.com/sdk/variantgate-agent-0.32.3.tgz hook crush'
