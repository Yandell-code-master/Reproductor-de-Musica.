# Verifica/instala dependencias de REA para este proyecto (Windows / OpenCode).
# Uso:
#   powershell -ExecutionPolicy Bypass -File .\scripts\setup-rea-tools.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\setup-rea-tools.ps1 -InstallRea
#
# No instala Java/Ghidra automáticamente (instalación manual recomendada).

param(
  [switch]$InstallRea
)

$ErrorActionPreference = "SilentlyContinue"

function Has-Cmd($name) {
  $null -ne (Get-Command $name -ErrorAction SilentlyContinue)
}

Write-Host "== REA skill (OpenCode / Windows) ==" -ForegroundColor Cyan
Write-Host "Proyecto: $PSScriptRoot\.."

# Node / npm
$node = Has-Cmd "node"
$npm = Has-Cmd "npm"
$npx = Has-Cmd "npx"
Write-Host ("node:  " + ($(if($node){ (node --version) } else { "FALTA" })))
Write-Host ("npm:   " + ($(if($npm){ (npm --version) } else { "FALTA" })))
Write-Host ("npx:   " + ($(if($npx){ "ok" } else { "FALTA" })))

# Python
$python = $null
if (Has-Cmd "python") { $python = "python" }
elseif (Has-Cmd "python3") { $python = "python3" }
Write-Host ("python:" + " " + ($(if($python){ (& $python --version 2>&1) } else { "FALTA (opcional, según motor)" })))

# Java (para Ghidra)
$java = Has-Cmd "java"
Write-Host ("java:  " + ($(if($java){ ((java -version 2>&1 | Select-Object -First 1)) } else { "FALTA (necesario para Ghidra)" })))

# REA
$rea = Has-Cmd "rea"
if ($rea) {
  Write-Host ("rea:   " + ((rea --version 2>&1 | Select-Object -Last 1)))
} else {
  Write-Host "rea:   FALTA (CLI global). Puedes usar npx -y rea-agents@6.7.0 ..."
  if ($InstallRea -and $npm) {
    Write-Host "Instalando rea-agents@6.7.0 global..." -ForegroundColor Yellow
    $ErrorActionPreference = "Continue"
    npm i -g rea-agents@6.7.0
    $ErrorActionPreference = "SilentlyContinue"
    if (Has-Cmd "rea") { Write-Host ("rea:   " + ((rea --version 2>&1 | Select-Object -Last 1))) }
  } elseif ($InstallRea -and -not $npm) {
    Write-Host "No se puede instalar: falta npm." -ForegroundColor Red
  }
}

# Ghidra
$ghidra = $env:GHIDRA_INSTALL_DIR
if ($ghidra -and (Test-Path $ghidra)) {
  Write-Host ("GHIDRA_INSTALL_DIR: $ghidra (ok)")
} else {
  Write-Host "GHIDRA_INSTALL_DIR: no configurado o ruta inválida (necesario para descompilación nativa con Ghidra)"
  Write-Host "  Ejemplo: setx GHIDRA_INSTALL_DIR 'C:\tools\ghidra_12.1.4_PUBLIC'" -ForegroundColor DarkGray
  Write-Host "  O configúralo en opencode.jsonc -> mcp.servers.rea.environment.GHIDRA_INSTALL_DIR" -ForegroundColor DarkGray
}

Write-Host ""
Write-Host "MCP (OpenCode): revisa opencode.jsonc y verifica con /mcps o: opencode mcp list" -ForegroundColor Cyan
Write-Host "Prueba rápida: npx -y rea-agents@6.7.0 --version" -ForegroundColor DarkGray
