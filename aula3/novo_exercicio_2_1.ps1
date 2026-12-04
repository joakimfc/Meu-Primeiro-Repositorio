# Cria a pasta local do exercicio 2.1 a partir do modelo (Windows, PowerShell).
# Uso: powershell -ExecutionPolicy Bypass -File aula3\novo_exercicio_2_1.ps1 -Nome "Seu Nome Completo"
param(
    [Parameter(Mandatory = $true)][string]$Nome,
    [string]$Pasta = (Join-Path $HOME "exercicio-2-1")
)
$ErrorActionPreference = "Stop"
$modelo = Join-Path $PSScriptRoot "modelo_2.1"
if (Test-Path $Pasta) { throw "A pasta $Pasta ja existe. Apague ou use -Pasta outro_caminho." }
New-Item -ItemType Directory -Path $Pasta | Out-Null
Get-ChildItem -Force $modelo | ForEach-Object { Copy-Item -Recurse -Force $_.FullName $Pasta }
$readme = Join-Path $Pasta "README.md"
$txt = (Get-Content -Raw -Encoding UTF8 $readme).Replace("NOME COMPLETO", $Nome)
[IO.File]::WriteAllText($readme, $txt)
[IO.File]::WriteAllText((Join-Path $Pasta ".autograde-exercise"), "2.1`n")
git -C $Pasta init -b main | Out-Null
Write-Host "[OK] Modelo copiado para $Pasta"
Write-Host ""
Write-Host "Proximos passos (um por vez):"
Write-Host "  1. Faca as partes A, B e C e substitua o conteudo dos 8 arquivos (veja aula3\README.md)."
Write-Host "  2. cd $Pasta"
Write-Host "  3. git add .   e   git commit -m `"feat: exercicio 2.1`""
Write-Host "  4. gh repo create exercicio-2-1 --public --source=. --push"
Write-Host "  5. autograde validar 2.1   (fora do terminal do agente)"
