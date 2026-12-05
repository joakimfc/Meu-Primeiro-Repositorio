# Aula 3 - Diagnostico de Servico Publico (ambiente)

Fonte: slides da Aula 3 (aula pratica, slides 48-59) e `exercicios/tutorial_2.1.md` do professor.
Todos os scripts sao para **Windows PowerShell 64 bits**, sem WSL/Docker.
(Os `.ps1` nao foram testados em PowerShell real; leia a saida e me envie qualquer erro.)

## O que a aula pratica exige
| Item | Para que | Como preparar |
|---|---|---|
| Claude Code logado | rodar `/grill-me` (parte C do 2.1) | ja instalado (Aula 2) |
| Skills `grill-me` **e `grilling`** | `/grill-me` | `aula3\instalar_grill_me.ps1` |
| `autograde` >= 0.4.0 | `autograde validar 2.1` | `cd ~\autograde-idp`, `git pull`, `pip install -e . --upgrade` |
| 2 assistentes de IA de modelos diferentes | parte B (pesquisador x auditor) | contas em 2 entre Gemini, ChatGPT, Claude.ai (Deep Research ativado no 1o) |
| Repo publico do exercicio com 8 arquivos | entrega | `aula3\novo_exercicio_2_1.ps1` |
| Checkouts paralelos (aula, nao pontuado) | produtividade | `aula3\slots.ps1` + `aula3\AGENTS.md` |
| Terminal WezTerm + **herdr** (Aula 2, slides 39-43) | um agente por painel, sessao sobrevive ao fechar a janela | `aula2\instalar_terminal.ps1` (ver `aula2\README.md`) |

Atencao: a skill `grill-me` so contem "chame a skill `grilling`". Se voce pedir ao Claude para instalar
apenas a URL do `grill-me` (como no slide 58), a `grilling` pode ficar de fora e o `/grill-me` nao funciona.
O script instala as duas.

## Passo a passo (um comando por vez, no PowerShell)
```powershell
cd ~\Meu-Primeiro-Repositorio
git pull
git checkout claude/peaceful-davinci-ek30xs
powershell -ExecutionPolicy Bypass -File aula3\instalar_grill_me.ps1
```
Atualize o autograder:
```powershell
cd ~\autograde-idp
git pull
pip install -e . --upgrade
pip install pyyaml
cd ~\Meu-Primeiro-Repositorio
```
Confira o ambiente:
```powershell
powershell -ExecutionPolicy Bypass -File aula3\verificar_aula3.ps1
```
Crie a pasta do exercicio 2.1 (copia o modelo, escreve README e `.autograde-exercise`, faz `git init`):
```powershell
powershell -ExecutionPolicy Bypass -File aula3\novo_exercicio_2_1.ps1 -Nome "Seu Nome Completo"
```

## Fluxo do exercicio 2.1 (resumo; o detalhe esta no tutorial do professor)
1. **A** - meta-prompt (>= 200 palavras) em `A_meta_prompt.md`. Escolha UM servico publico concreto (servico, canal, orgao).
2. **B** - v1 (assistente 1) -> auditoria_v1 (assistente 2, modelo diferente) -> v2 -> auditoria_v2 -> v3. Cada arquivo >= 300 palavras (autograde: auditorias >= 100 no tutorial, 300 na lista de entregaveis; use 300).
3. **C** - na pasta do exercicio, `claude`, depois `/grill-me` com a v3 e o PDF da Aula 2 como contexto
   (ex.: `@relatorio_v3 @C:\caminho\Aula02.pdf`; **nao** copie o PDF para dentro do repo: ele exige exatamente 8 arquivos + README + marcador).
   Responda >= 8 rodadas; salve o transcript em `C_grill_transcript.md` e o mapa (RACI ou mermaid, >= 7 atores) em `C_mapa_atores.md`.
   Todo ator do mapa deve aparecer no transcript.
4. Commit, `gh repo create exercicio-2-1 --public --source=. --push`, e `autograde validar 2.1` **fora** do terminal do agente (limite de 10 previews/dia).

Cuidados: anonimize nomes reais nos transcripts (repo publico) e nao rode o `/grill-me` antes de terminar a parte B.

## Outras atividades da aula (sem ambiente especial)
- Quiz da Aula 2 (1 ponto extra; use o email do cadastro da turma).
- Meta Prompt (10 min) e Deep Research Adversarial (15 min): so contas de IA, sem instalacao.
