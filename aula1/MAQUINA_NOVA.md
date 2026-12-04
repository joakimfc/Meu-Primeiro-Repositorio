# Maquina nova (Windows + WSL2) - Aulas 1 e 2

Os exercicios 1.x e 2.x ja foram feitos; falta so reconfigurar o ambiente.
Fonte: tutorial_aluno.md do professor + slides das Aulas 1 e 2 (instalacao do Claude Code).

## 1. No Windows (PowerShell como administrador, uma vez)
```powershell
wsl --install -d Ubuntu
```
Reinicie, abra o app "Ubuntu" e crie usuario/senha. Opcional (editor): VS Code + extensao "WSL".

## 2. Dentro do Ubuntu (WSL)
Trabalhe no sistema de arquivos do Linux (`~`), nao em `/mnt/c` (mais rapido e sem problemas de permissao).
```bash
cd ~
git clone https://github.com/joakimfc/Meu-Primeiro-Repositorio.git
cd Meu-Primeiro-Repositorio
GIT_NAME="Seu Nome" GIT_EMAIL="26204151@aluno.idp.edu.br" bash aula1/setup_wsl.sh
```
O script instala git, Python 3 (+venv), `gh`, Claude Code e a CLI `autograde`
(em `~/autograde-idp`, usando venv). Ele pode ser repetido sem problema.
Se o clone pedir login, faca antes o passo 3 e depois o clone (ou use `gh repo clone`).

## 3. Passos interativos (nao automatizaveis)
| Ordem | Comando | Observacao |
|---|---|---|
| 1 | `source ~/.bashrc` | carrega o PATH |
| 2 | `gh auth login` | GitHub.com, HTTPS, Yes, browser |
| 3 | `claude` | login com conta Claude Pro/Max (ou API) |
| 4 | `autograde login` | conta Google **institucional** |
| 5 | `autograde perfil` | grava o github_username (so uma vez) |
| 6 | `autograde doctor` | diagnostico completo |
| 7 | `bash aula1/verificar_ambiente.sh` | checklist local |

## 4. Atualizar o autograder (o 2.1 exige >= 0.4.0; o setup ja instala a 0.9.0)
```bash
cd ~/autograde-idp && git pull && .venv/bin/pip install -e . --upgrade
```

## 5. Opcionais vistos nas aulas
- Codex (OpenAI): `npm i -g @openai/codex` (precisa de Node.js) - a Aula 2 recomenda usar os dois agentes.
- Skill `/grill-me` (Aula 3): dentro do `claude`, peca "instale esta skill pra mim
  https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me".
- Checkouts paralelos (Aula 3): `git clone <repo> projeto-slot-1`, `-2`, `-3`, um agente por pasta.

## Notas do teste do script (Ubuntu 24.04 limpo em Docker)
- Testados: pacotes, `gh` (plano B via apt), identidade do git, `autograde` (0.9.0 + `autograde doctor`) e repeticao do script.
- Nao testados: instalador do Claude Code e repositorio oficial do `gh` (bloqueados pelo proxy do ambiente de teste).
- O `pyproject.toml` do `autograde-idp` nao declara `pyyaml`; o script instala o pacote para evitar `ModuleNotFoundError: yaml`. Vale avisar o professor.
