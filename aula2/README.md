# Aula 2 - Agentes de IA (ambiente complementar)

O ambiente basico (Claude Code, git, gh, autograde) esta em `../aula1/MAQUINA_NOVA.md`.
Esta pasta cobre o que os slides 38-43 pedem alem disso.

## Terminal com multiplexador (WezTerm + herdr)
- **Por que:** se o agente e filho do terminal, fechar a janela mata o agente. O herdr roda um servidor
  separado; a janela e so uma vista (detach/attach). Util para os checkouts paralelos da Aula 3
  (um agente por painel, estado working/blocked/done/idle na barra lateral).
- **Instalar (Windows):** `powershell -ExecutionPolicy Bypass -File aula2\instalar_terminal.ps1`
  (WezTerm via `winget install wez.wezterm`; herdr via `irm https://herdr.dev/install.ps1 | iex`; mais `pip install black`).
- **Atalhos (slide 41):** `Ctrl+B` prefixo; `V` divide vertical; `%` divide horizontal; `X` fecha o painel.
  Hierarquia: workspace (repo/projeto) > aba > painel. Para reatar depois de fechar a janela: `herdr`.
- O professor classifica como "curva de aprendizado maior, beneficio justifica" - e opcional, mas recomendado.
- Alternativas citadas: tmux, screen (no WSL/Linux).

## Exercicio dos hooks (slide 38)
`pip install black`, `mkdir aula-hooks`, `cd aula-hooks`, `claude`, e os prompts A, B e C do slide
(hook PostToolUse em `.claude/settings.json` rodando `python -m black` apos Edit/Write).
Hooks so sao lidos ao iniciar a sessao: depois do Prompt B, `/exit` e `claude` de novo.

## Configuracao do Claude Code (slides 20-26)
`/model` (Sonnet), `Shift+Tab` ate o modo Auto, `autoCompactWindow` 280000 no `settings.json`, `/init` para gerar o `CLAUDE.md`.
