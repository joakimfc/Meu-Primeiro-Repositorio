# Terminal da Aula 2 (slides 39-43): WezTerm + herdr + black. Windows PowerShell 64 bits.
# Uso: powershell -ExecutionPolicy Bypass -File aula2\instalar_terminal.ps1
# Os comandos sao os do slide do professor; o instalador do herdr vem de https://herdr.dev/install.ps1
# (leia o script antes se quiser: irm https://herdr.dev/install.ps1)
$ErrorActionPreference = "Stop"
Write-Host "==> WezTerm"
winget install -e --id wez.wezterm
Write-Host "==> herdr"
powershell -ExecutionPolicy Bypass -c "irm https://herdr.dev/install.ps1 | iex"
Write-Host "==> black (exercicio dos hooks, slide 38)"
pip install black
Write-Host ""
Write-Host "Feche e abra o terminal (de preferencia o WezTerm) e confira:  herdr --version ; python -m black --version"
