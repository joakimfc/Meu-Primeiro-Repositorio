# Cria checkouts paralelos (um por slot) de um repositorio (Windows, PowerShell).
# Uso: powershell -ExecutionPolicy Bypass -File aula3\slots.ps1 -Repo joakimfc/Meu-Primeiro-Repositorio -N 3
param(
    [Parameter(Mandatory = $true)][string]$Repo,   # dono/nome
    [int]$N = 3,
    [string]$Destino = (Join-Path $HOME "slots")
)
$ErrorActionPreference = "Stop"
$nome = ($Repo -split "/")[-1]
New-Item -ItemType Directory -Force -Path $Destino | Out-Null
for ($i = 1; $i -le $N; $i++) {
    $pasta = Join-Path $Destino "$nome-slot-$i"
    if (Test-Path $pasta) { Write-Host "[PULA] $pasta ja existe"; continue }
    gh repo clone $Repo $pasta
    Write-Host "[OK] $pasta"
}
Write-Host ""
Write-Host "Abra um terminal por pasta e rode 'claude' em cada uma (uma tarefa diferente por slot)."
