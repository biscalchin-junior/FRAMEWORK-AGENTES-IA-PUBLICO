# Instalador dos comandos do framework (Windows / PowerShell)
#
# Uso (na pasta do framework):
#   powershell -ExecutionPolicy Bypass -File .\instalar.ps1
#
# Opções:
#   -Ferramentas <lista>  Em quais ferramentas instalar: claude, antigravity, codex ou todas, separadas por
#                         vírgula (ex.: -Ferramentas "claude,codex"). Padrão: as que o instalador achar neste
#                         computador (pasta de configuração ou comando da ferramenta).
#   -Destino <pasta>      Pasta que faz o papel da sua pasta de usuário. Padrão: $HOME. Útil para testar sem
#                         mexer nas suas ferramentas; com -Destino e sem -Ferramentas, instala nas três.
#   -Forcar               Substitui um comando que já existe e que NÃO foi instalado por este script.
#   -Desinstalar          Remove só os comandos que este script instalou, nas três ferramentas.
#
# Onde cada ferramenta lê os comandos (conferido na documentação oficial em 30/11/2026; links em agentes/*.md):
#   Claude Code         <usuário>\.claude\skills
#   Google Antigravity  <usuário>\.gemini\config\skills
#   OpenAI Codex        <usuário>\.agents\skills
#
# O que ele faz: copia cada comando da pasta "skills" do framework para a pasta de comandos de cada ferramenta
# e troca o marcador {{PASTA_DO_FRAMEWORK}} pelo caminho real desta pasta. Para atualizar depois de um
# "git pull", rode de novo. Ele nunca apaga nada além das pastas dos 5 comandos que ele mesmo criou.

param(
    [string]$Destino = $HOME,
    [string]$Ferramentas = "",
    [switch]$Forcar,
    [switch]$Desinstalar
)

$ErrorActionPreference = "Stop"
$marcador = "{{PASTA_DO_FRAMEWORK}}"
$arquivoMarca = ".instalado-pelo-framework"
$raiz = $PSScriptRoot
$origem = Join-Path $raiz "skills"
$utf8 = New-Object System.Text.UTF8Encoding($false)

# Lugar único dos caminhos de cada ferramenta (se uma ferramenta mudar a pasta numa atualização, mude só aqui).
$pastas = [ordered]@{
    "claude"      = ".claude\skills"
    "antigravity" = ".gemini\config\skills"
    "codex"       = ".agents\skills"
}
$nomes = @{ "claude" = "Claude Code"; "antigravity" = "Antigravity"; "codex" = "Codex" }
$comoChamar = @{ "claude" = "/triagem"; "antigravity" = "/triagem"; "codex" = '$triagem (ou /skills)' }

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

function Test-Comando([string]$nome) { return [bool](Get-Command $nome -ErrorAction SilentlyContinue) }

function Find-Ferramentas {
    $achadas = @()
    if ((Test-Path -LiteralPath (Join-Path $Destino ".claude")) -or (Test-Comando "claude")) { $achadas += "claude" }
    $gemini = Join-Path $Destino ".gemini"
    if ((Test-Path -LiteralPath (Join-Path $gemini "config")) -or (Test-Path -LiteralPath (Join-Path $gemini "antigravity")) -or
        (Test-Path -LiteralPath (Join-Path $gemini "antigravity-cli")) -or (Test-Path -LiteralPath (Join-Path $gemini "antigravity-ide")) -or
        (Test-Comando "antigravity") -or (Test-Comando "agy")) { $achadas += "antigravity" }
    if ((Test-Path -LiteralPath (Join-Path $Destino ".codex")) -or (Test-Comando "codex")) { $achadas += "codex" }
    return $achadas
}

$destinoPadrao = ($Destino -eq $HOME)
if ($Desinstalar) {
    $escolhidas = @($pastas.Keys)
} elseif ($Ferramentas.Trim()) {
    $escolhidas = @()
    foreach ($f in ($Ferramentas.ToLower() -split "[,; ]+" | Where-Object { $_ })) {
        if ($f -eq "todas") { $escolhidas = @($pastas.Keys); break }
        if (-not $pastas.Contains($f)) {
            Write-Host "Ferramenta desconhecida: '$f'. Use claude, antigravity, codex ou todas." -ForegroundColor Red
            exit 1
        }
        if ($escolhidas -notcontains $f) { $escolhidas += $f }
    }
} elseif (-not $destinoPadrao) {
    $escolhidas = @($pastas.Keys)
} else {
    $escolhidas = @(Find-Ferramentas)
    if (-not $escolhidas) {
        Write-Host "Não achei Claude Code, Antigravity nem Codex neste computador." -ForegroundColor Red
        Write-Host "Diga em qual instalar, por exemplo: -Ferramentas claude  (ou antigravity, codex, todas)." -ForegroundColor Red
        exit 1
    }
}

if ($Desinstalar) {
    foreach ($f in $escolhidas) {
        $base = Join-Path $Destino $pastas[$f]
        foreach ($c in $comandos) {
            $alvo = Join-Path $base $c.Name
            if (Test-Path -LiteralPath (Join-Path $alvo $arquivoMarca)) {
                Remove-Item -LiteralPath $alvo -Recurse -Force
                Write-Host "Removido ($($nomes[$f])): $($c.Name)"
            } elseif (Test-Path -LiteralPath $alvo) {
                Write-Host "Mantido ($($nomes[$f]), não foi instalado por este script): $($c.Name)" -ForegroundColor Yellow
            }
        }
    }
    exit 0
}

Write-Host ""
foreach ($f in $escolhidas) {
    $base = Join-Path $Destino $pastas[$f]
    New-Item -ItemType Directory -Force -Path $base | Out-Null
    $instalados = @()
    $pulados = @()
    foreach ($c in $comandos) {
        $alvo = Join-Path $base $c.Name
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
    Write-Host "$($nomes[$f]) ($base)" -ForegroundColor Cyan
    if ($instalados) { Write-Host ("  Instalados: " + ($instalados -join ", ")) -ForegroundColor Green }
    if ($pulados) {
        Write-Host ("  Pulados (já existiam e não foram instalados por este script): " + ($pulados -join ", ")) -ForegroundColor Yellow
        Write-Host "  Para substituí-los, rode de novo com -Forcar (guarde uma cópia antes, se quiser)." -ForegroundColor Yellow
    }
}
$fora = @($pastas.Keys | Where-Object { $escolhidas -notcontains $_ })
if ($fora -and -not $Ferramentas.Trim()) {
    Write-Host ("Não instalado em: " + (($fora | ForEach-Object { $nomes[$_] }) -join ", ") + " (não achei neste computador; use -Ferramentas para escolher).")
}
Write-Host ""
Write-Host "Pasta do framework gravada nos comandos: $caminho"
Write-Host "Próximo passo: abra a ferramenta numa pasta de projeto e chame a triagem (reinicie a ferramenta se o comando não aparecer):"
foreach ($f in $escolhidas) { Write-Host "  $($nomes[$f]): $($comoChamar[$f])" }
