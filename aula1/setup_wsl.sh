#!/usr/bin/env bash
# Setup da maquina nova (Windows + WSL2/Ubuntu) para as Aulas 1 e 2.
# Rode DENTRO do WSL (terminal Ubuntu):  bash aula1/setup_wsl.sh
# Variaveis opcionais: GIT_NAME="Seu Nome"  GIT_EMAIL="26204151@aluno.idp.edu.br"
# Etapas isoladas: bash setup_wsl.sh pacotes|gh|git|claude|autograde  (sem argumento = todas)
set -euo pipefail
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
export DEBIAN_FRONTEND=noninteractive
log() { printf '\n==> %s\n' "$*"; }

pacotes() {
  log "Pacotes base: git, curl, Python 3 (pip + venv)"
  $SUDO apt-get update -y
  $SUDO apt-get install -y git curl ca-certificates python3 python3-pip python3-venv
}

gh_cli() {
  if command -v gh >/dev/null; then log "gh ja instalado: $(gh --version | head -1)"; return; fi
  log "Instalando GitHub CLI (repositorio oficial; plano B: pacote do Ubuntu)"
  if ! gh_repo_oficial; then
    echo "AVISO: repositorio oficial indisponivel; usando o pacote 'gh' do Ubuntu (mais antigo, serve para o curso)."
    $SUDO apt-get install -y gh
  fi
}

gh_repo_oficial() {
  $SUDO mkdir -p -m 755 /etc/apt/keyrings
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | $SUDO tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null || return 1
  $SUDO chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | $SUDO tee /etc/apt/sources.list.d/github-cli.list >/dev/null
  $SUDO apt-get update -y && $SUDO apt-get install -y gh
}

git_cfg() {
  log "Identidade do git"
  [ -n "${GIT_NAME:-}" ]  && git config --global user.name  "$GIT_NAME"
  [ -n "${GIT_EMAIL:-}" ] && git config --global user.email "$GIT_EMAIL"
  git config --global init.defaultBranch main
  echo "user.name : $(git config --global user.name || echo '(VAZIO - defina GIT_NAME)')"
  echo "user.email: $(git config --global user.email || echo '(VAZIO - defina GIT_EMAIL)')"
}

claude_code() {
  if command -v claude >/dev/null; then log "Claude Code ja instalado: $(claude --version)"; return; fi
  log "Instalando Claude Code (instalador oficial)"
  curl -fsSL https://claude.ai/install.sh | bash || echo "AVISO: falhou o instalador do Claude Code; rode depois: curl -fsSL https://claude.ai/install.sh | bash"
}

instalar_autograde() {
  log "CLI autograde (venv em ~/autograde-idp/.venv, comando em ~/.local/bin)"
  [ -d "$HOME/autograde-idp/.git" ] || git clone https://github.com/alexlopespereira/autograde-idp.git "$HOME/autograde-idp"
  git -C "$HOME/autograde-idp" pull --ff-only
  python3 -m venv "$HOME/autograde-idp/.venv"
  "$HOME/autograde-idp/.venv/bin/pip" install -q -e "$HOME/autograde-idp" --upgrade
  # o pyproject do autograde-idp nao declara pyyaml, mas o codigo importa yaml
  "$HOME/autograde-idp/.venv/bin/pip" install -q pyyaml
  mkdir -p "$HOME/.local/bin"
  ln -sf "$HOME/autograde-idp/.venv/bin/autograde" "$HOME/.local/bin/autograde"
  grep -q '.local/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
  export PATH="$HOME/.local/bin:$PATH"
  autograde --version
}

proximos() {
  cat <<'T'

==> Pronto. Passos interativos (voce precisa fazer, nesta ordem):
  1. source ~/.bashrc
  2. gh auth login          (GitHub.com, HTTPS, Yes, Login with a web browser)
  3. claude                 (login com conta Claude Pro/Max ou API)
  4. autograde login        (conta Google INSTITUCIONAL, codigo em google.com/device)
  5. autograde perfil       (grava seu github_username - so aceita uma vez)
  6. autograde doctor       (diagnostico geral)
  7. bash aula1/verificar_ambiente.sh
T
}

if [ $# -eq 0 ]; then pacotes; gh_cli; git_cfg; claude_code; instalar_autograde; proximos
else for e in "$@"; do case "$e" in
  pacotes) pacotes;; gh) gh_cli;; git) git_cfg;; claude) claude_code;; autograde) instalar_autograde;;
  *) echo "etapa desconhecida: $e" >&2; exit 2;; esac; done; fi
