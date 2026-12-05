# Instalador de una linea para jh1.5 en Windows 10 y 11 (PowerShell 5.1 y curl.exe incluidos).
#
#   curl.exe -fsSL https://raw.githubusercontent.com/jonathanperore-coder/jh1.5/main/get.ps1 | powershell -NoProfile -ExecutionPolicy Bypass -Command -
#
# Descarga el instalador de la ultima version, lo ejecuta en silencio (solo para este usuario, sin pedir permisos de
# administrador) y abre jh1.5. Usa curl.exe, no curl: en Windows PowerShell 5.1, curl es un alias de Invoke-WebRequest.
#
# Variables de entorno opcionales:
#   JH15_VERSION   instalar esta version (por ejemplo v1.5.0) en lugar de la ultima
#   JH15_REPO      repositorio de GitHub owner/repo (valor predeterminado: jonathanperore-coder/jh1.5)
#   JH15_URL       URL exacta del instalador que se va a descargar
#   JH15_NO_OPEN   usar 1 para instalar sin iniciar jh1.5
#
# Se lee desde stdin. PowerShell ejecuta cada instruccion completa al recibirla, por eso todo el instalador esta dentro
# de un solo bloque que termina en la ultima linea: si la descarga se corta, no se ejecuta parcialmente. Este archivo
# solo usa caracteres ASCII para funcionar con la pagina de codigos de Windows PowerShell 5.1.

& {
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue'

  $name = 'jh1.5-windows-x64-setup.exe'
  $repo = if ($env:JH15_REPO) { $env:JH15_REPO } else { 'jonathanperore-coder/jh1.5' }
  $url = $env:JH15_URL
  if (-not $url) {
    if ($env:JH15_VERSION) { $url = "https://github.com/$repo/releases/download/$($env:JH15_VERSION)/$name" }
    else { $url = "https://github.com/$repo/releases/latest/download/$name" }
  }

  if (-not [Environment]::Is64BitOperatingSystem) {
    Write-Host 'error: jh1.5 necesita Windows de 64 bits.' -ForegroundColor Red
    exit 1
  }

  $tmp = Join-Path ([IO.Path]::GetTempPath()) ('jh1.5-' + [Guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Force -Path $tmp | Out-Null
  $setup = Join-Path $tmp $name

  try {
    Write-Host 'Instalador de jh1.5'
    Write-Host "-> descargando $url"
    $curl = Get-Command curl.exe -CommandType Application -ErrorAction SilentlyContinue
    if ($curl) {
      & $curl.Source -fsSL $url -o $setup
      if ($LASTEXITCODE -ne 0) { throw "fallo la descarga: codigo de salida de curl $LASTEXITCODE" }
    } else {
      [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
      Invoke-WebRequest -Uri $url -OutFile $setup -UseBasicParsing
    }
    if (-not (Test-Path $setup) -or (Get-Item $setup).Length -lt 1MB) { throw 'la descarga del instalador esta incompleta' }

    # Cierra las versiones abiertas para que el instalador pueda reemplazarlas.
    $dirs = @((Join-Path $env:LOCALAPPDATA 'jh1.5'), (Join-Path $env:ProgramFiles 'jh1.5'))
    $oldDirs = @((Join-Path $env:LOCALAPPDATA 'Jarvis'), (Join-Path $env:ProgramFiles 'Jarvis'))
    $runningDirs = $dirs + $oldDirs
    Get-Process -Name jarvis, roamies -ErrorAction SilentlyContinue | Where-Object {
      $p = $_.Path; $p -and ($runningDirs | Where-Object { $p.StartsWith($_, [StringComparison]::OrdinalIgnoreCase) })
    } | Stop-Process -Force -ErrorAction SilentlyContinue

    Write-Host '-> instalando'
    $proc = Start-Process -FilePath $setup -ArgumentList '/S' -Wait -PassThru
    if ($proc.ExitCode -ne 0) { throw "el instalador fallo (codigo de salida $($proc.ExitCode))" }

    $app = $dirs | ForEach-Object { Join-Path $_ 'jarvis.exe' } | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $app) { throw 'la instalacion termino, pero no encuentro jh1.5 en la carpeta esperada' }
    Get-ChildItem (Split-Path $app) -Filter 'roamies*.exe' -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue

    if ($env:JH15_NO_OPEN -ne '1') { Start-Process -FilePath $app }
    Write-Host "jh1.5 quedo instalado en $(Split-Path $app)" -ForegroundColor Green
  } catch {
    Write-Host "error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
  } finally {
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
  }
}
