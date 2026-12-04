# Maquina nova (Windows nativo, PowerShell 64 bits) - Aulas 1 e 2

Segue a Parte 1 do tutorial do professor (tutorial_aluno.md) e os slides da Aula 2.
Testado em 04/12/2026: `autograde doctor` passou em todos os itens.

Cuidados no PowerShell 5.1: nao existe `&&` (um comando por linha); use o
"Windows PowerShell" sem `(x86)` (o instalador do Claude Code recusa o de 32 bits);
trabalhe em `C:\Users\<voce>` (nao em `C:\Windows\system32`, que e a pasta quando se abre como administrador).

## 1. Instalar
```powershell
winget install -e --id Python.Python.3.12
winget install -e --id Git.Git
winget install -e --id GitHub.cli
irm https://claude.ai/install.ps1 | iex
```
Adicione `C:\Users\<voce>\.local\bin` ao PATH do usuario (o instalador avisa) e abra um PowerShell novo.
Confira: `python --version`, `git --version`, `gh --version`, `claude --version`.

## 2. Configurar git e gh
```powershell
git config --global user.name "Seu Nome"
git config --global user.email "26204151@aluno.idp.edu.br"
gh auth login
```
(GitHub.com, HTTPS, Yes, Login with a web browser)

## 3. CLI autograde
```powershell
cd ~
git clone https://github.com/alexlopespereira/autograde-idp.git
cd autograde-idp
pip install -e .
pip install pyyaml
```
O `pyproject.toml` do professor nao declara `pyyaml`, mas o codigo importa `yaml`.
Atualizar (ex.: exercicio 2.1 exige >= 0.4.0): `git pull` e `pip install -e . --upgrade` dentro de `autograde-idp`.

## 4. Login e conferencia
```powershell
autograde login      # conta Google do roster, codigo em google.com/device
autograde perfil     # grava o github_username (so uma vez)
autograde whoami
autograde doctor     # rode dentro de um repo SEU; no clone do professor o item "repo pertence a voce" falha
```

## 5. Claude Code
Rode `claude` e faca o login. Validar exercicios (`autograde validar <id>`) deve ser feito fora do terminal do agente.
