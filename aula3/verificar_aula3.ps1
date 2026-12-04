# Verifica o ambiente da Aula 3 (Windows, PowerShell).
# Uso: powershell -ExecutionPolicy Bypass -File aula3\verificar_aula3.ps1 [-Pasta C:\caminho\exercicio-2-1]
param([string]$Pasta = (Join-Path $HOME "exercicio-2-1"))
$ok = 0; $falha = 0
function Check($desc, [scriptblock]$teste, $dica) {
    $r = $false
    try { $r = [bool](& $teste) } catch { $r = $false }
    if ($r) { Write-Host "[OK]    $desc"; $script:ok++ }
    else { Write-Host "[FALHA] $desc  ->  $dica"; $script:falha++ }
}
Check "claude instalado" { Get-Command claude -ErrorAction Stop } "irm https://claude.ai/install.ps1 | iex"
Check "gh autenticado" { gh auth status 2>&1 | Out-Null; $LASTEXITCODE -eq 0 } "gh auth login"
Check "autograde instalado" { Get-Command autograde -ErrorAction Stop } "cd ~\autograde-idp; pip install -e ."
Check "autograde >= 0.4.0 (exigido pelo 2.1)" {
    $t = (autograde --version 2>&1 | Out-String)
    $m = [regex]::Match($t, '(\d+)\.(\d+)\.(\d+)')
    $v = [version]("{0}.{1}.{2}" -f $m.Groups[1].Value, $m.Groups[2].Value, $m.Groups[3].Value)
    $v -ge [version]"0.4.0"
} "cd ~\autograde-idp; git pull; pip install -e . --upgrade"
Check "pyyaml instalado" { python -c "import yaml" 2>$null; $LASTEXITCODE -eq 0 } "pip install pyyaml"
Check "skill grill-me instalada" { Test-Path (Join-Path $HOME ".claude\skills\grill-me\SKILL.md") } "aula3\instalar_grill_me.ps1"
Check "skill grilling instalada (dependencia do grill-me)" { Test-Path (Join-Path $HOME ".claude\skills\grilling\SKILL.md") } "aula3\instalar_grill_me.ps1"

if (Test-Path $Pasta) {
    Write-Host ""
    Write-Host "Exercicio 2.1 em: $Pasta"
    $minimos = [ordered]@{
        "A_meta_prompt.md" = 200; "B_relatorio_assistente_v1.md" = 300; "B_relatorio_auditoria_v1.md" = 300
        "B_relatorio_assistente_v2.md" = 300; "B_relatorio_auditoria_v2.md" = 300
        "B_relatorio_assistente_v3.md" = 300; "C_grill_transcript.md" = 0; "C_mapa_atores.md" = 0
    }
    foreach ($arq in $minimos.Keys) {
        $p = Join-Path $Pasta $arq
        $n = 0
        if (Test-Path $p) { $n = (Get-Content -Raw -Encoding UTF8 $p | Measure-Object -Word).Words }
        $min = $minimos[$arq]
        Check "$arq ($n palavras, minimo $min)" { (Test-Path $p) -and ($n -ge $min) -and -not ((Get-Content -Raw -Encoding UTF8 $p) -match "substitua por conteudo real") } "escreva/cole o conteudo real"
    }
    Check ".autograde-exercise contem 2.1" { ((Get-Content -Raw (Join-Path $Pasta ".autograde-exercise")).Trim()) -eq "2.1" } "echo 2.1 > .autograde-exercise"
    Check "README.md existe" { Test-Path (Join-Path $Pasta "README.md") } "crie README com seu nome e indice"
} else {
    Write-Host ""
    Write-Host "(pasta do exercicio nao encontrada: $Pasta - rode novo_exercicio_2_1.ps1)"
}
Write-Host ""
Write-Host "Resumo: $ok ok, $falha pendente(s)"
