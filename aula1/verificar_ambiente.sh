#!/usr/bin/env bash
# Verifica os pre-requisitos da Aula 1 (tutorial_aluno.md, Parte 1).
# Uso: bash aula1/verificar_ambiente.sh
ok=0; falha=0
check() { # descricao, comando, dica
  if eval "$2" >/dev/null 2>&1; then echo "[OK]    $1"; ok=$((ok+1))
  else echo "[FALHA] $1  ->  $3"; falha=$((falha+1)); fi
}
PY=$(command -v python3 || command -v python)
check "Python >= 3.9" "[ -n \"$PY\" ] && $PY -c 'import sys; sys.exit(sys.version_info<(3,9))'" "instale Python 3.9+"
check "git instalado" "git --version" "instale o git"
check "git user.name configurado" "git config --global user.name" 'git config --global user.name "Seu Nome"'
check "git user.email configurado" "git config --global user.email" 'git config --global user.email "seu.email@aluno.idp.edu.br"'
check "gh instalado" "gh --version" "winget install --id GitHub.cli | brew install gh | sudo apt install gh"
check "gh autenticado" "gh auth status" "gh auth login (GitHub.com, HTTPS, browser)"
check "autograde instalado" "autograde --version" "git clone https://github.com/alexlopespereira/autograde-idp.git && cd autograde-idp && pip install -e ."
check "autograde logado" "autograde whoami" "autograde login (conta Google institucional)"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  check "repo tem remote origin" "git config --get remote.origin.url" "git remote add origin <url>"
  check "repo e publico" "[ \"\$(gh repo view --json isPrivate -q .isPrivate)\" = false ]" "gh repo edit --visibility public --accept-visibility-change-consequences"
  check "ultimo commit em main < 24h" "[ \$(( \$(date +%s) - \$(git log -1 --format=%ct origin/main) )) -lt 86400 ]" "faca um commit novo em main e de push antes do autograde validar 1.1"
fi
echo; echo "Resumo: $ok ok, $falha pendente(s)"
[ "$falha" -eq 0 ]
