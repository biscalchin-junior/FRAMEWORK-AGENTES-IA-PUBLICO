# Instalador dos comandos do framework (Windows / PowerShell)
#
# Uso (na pasta do framework):
#   powershell -ExecutionPolicy Bypass -File .\instalar.ps1
#
# Opções:
#   -Destino <pasta>   Onde instalar os comandos. Padrão: a pasta de skills do Claude Code do seu usuário
#                      ($HOME\.claude\skills). Útil para testar sem mexer no seu Claude Code.
#   -Forcar            Substitui um comando que já existe e que NÃO foi instalado por este script.
#   -Desinstalar       Remove só os comandos que este script instalou.
#
# O que ele faz: copia cada comando da pasta "skills" do framework para a pasta de comandos do Claude Code
# e troca o marcador {{PASTA_DO_FRAMEWORK}} pelo caminho real desta pasta. Para atualizar depois de um
# "git pull", rode de novo. Ele nunca apaga nada além das pastas dos 5 comandos que ele mesmo criou.

param(
    [string]$Destino = (Join-Path $HOME ".claude\skills"),
    [switch]$Forcar,
    [switch]$Desinstalar
)

$ErrorActionPreference = "Stop"
$marcador = "{{PASTA_DO_FRAMEWORK}}"
$arquivoMarca = ".instalado-pelo-framework"
$raiz = $PSScriptRoot
$origem = Join-Path $raiz "skills"
$utf8 = New-Object System.Text.UTF8Encoding($false)

if (-not (Test-Path -LiteralPath $origem)) {
    Write-Host "Não achei a pasta 'skills' ao lado deste script. Rode o instalador de dentro da pasta do framework." -ForegroundColor Red
    exit 1
}

# Caminho do framework com barras normais: funciona no Windows e evita problemas com barras invertidas.
$caminho = ($raiz -replace "\\", "/")

$comandos = Get-ChildItem -LiteralPath $origem -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "SKILL.md") }
if (-not $comandos) {
    Write-Host "Nenhum comando encontrado em $origem." -ForegroundColor Red
    exit 1
}

if ($Desinstalar) {
    foreach ($c in $comandos) {
        $alvo = Join-Path $Destino $c.Name
        if (Test-Path -LiteralPath (Join-Path $alvo $arquivoMarca)) {
            Remove-Item -LiteralPath $alvo -Recurse -Force
            Write-Host "Removido: /$($c.Name)"
        } elseif (Test-Path -LiteralPath $alvo) {
            Write-Host "Mantido (não foi instalado por este script): /$($c.Name)" -ForegroundColor Yellow
        }
    }
    exit 0
}

New-Item -ItemType Directory -Force -Path $Destino | Out-Null

$instalados = @()
$pulados = @()
foreach ($c in $comandos) {
    $alvo = Join-Path $Destino $c.Name
    $minha = Test-Path -LiteralPath (Join-Path $alvo $arquivoMarca)
    if ((Test-Path -LiteralPath $alvo) -and -not $minha -and -not $Forcar) {
        $pulados += $c.Name
        continue
    }
    New-Item -ItemType Directory -Force -Path $alvo | Out-Null
    $texto = [System.IO.File]::ReadAllText((Join-Path $c.FullName "SKILL.md"), $utf8)
    $texto = $texto.Replace($marcador, $caminho)
    [System.IO.File]::WriteAllText((Join-Path $alvo "SKILL.md"), $texto, $utf8)
    [System.IO.File]::WriteAllText((Join-Path $alvo $arquivoMarca), "origem: $caminho`n", $utf8)
    $instalados += $c.Name
}

Write-Host ""
if ($instalados) { Write-Host ("Instalados: " + (($instalados | ForEach-Object { "/$_" }) -join ", ")) -ForegroundColor Green }
if ($pulados) {
    Write-Host ("Pulados (já existiam e não foram instalados por este script): " + (($pulados | ForEach-Object { "/$_" }) -join ", ")) -ForegroundColor Yellow
    Write-Host "Para substituí-los, rode de novo com -Forcar (guarde uma cópia antes, se quiser)." -ForegroundColor Yellow
}
Write-Host ""
Write-Host "Pasta do framework gravada nos comandos: $caminho"
Write-Host "Destino dos comandos: $Destino"
Write-Host "Próximo passo: abra o Claude Code numa pasta de projeto e digite /triagem (reinicie o Claude Code se o comando não aparecer)."
