# Instala a skill /grill-me para o Claude Code (Windows, PowerShell).
# IMPORTANTE: grill-me so chama a skill "grilling"; as DUAS precisam estar instaladas.
# Uso: powershell -ExecutionPolicy Bypass -File aula3\instalar_grill_me.ps1
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = "https://raw.githubusercontent.com/mattpocock/skills/main/skills/productivity"
foreach ($nome in @("grill-me", "grilling")) {
    $dir = Join-Path $HOME ".claude\skills\$nome"
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $dest = Join-Path $dir "SKILL.md"
    Invoke-WebRequest -UseBasicParsing -Uri "$base/$nome/SKILL.md" -OutFile $dest
    Write-Host "[OK] $nome -> $dest"
}
Write-Host ""
Write-Host "Pronto. Abra o claude em uma pasta e digite /grill-me (use /reload-skills se ja estava aberto)."
