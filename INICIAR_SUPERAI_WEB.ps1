$webDir = "C:\IA INTERACTIVO 062026\SuperAI\build\web"
Set-Location $webDir

Write-Host "Iniciando servidor local para Super AI..."

# Abrir navegador (Chrome o Edge) antes de bloquear el proceso
$url = "http://localhost:8080"
# Intentar Chrome primero
if (Get-Command chrome -ErrorAction SilentlyContinue) {
    Start-Process chrome $url
} elseif (Get-Command msedge -ErrorAction SilentlyContinue) {
    Start-Process msedge $url
} else {
    Write-Warning "Chrome o Edge no encontrados en PATH. Abra manualmente $url"
}

# Detectar Python
$python = Get-Command python -ErrorAction SilentlyContinue
if ($python) {
    Write-Host "Usando Python para servir"
    python -m http.server 8080
    exit $LASTEXITCODE
}

# Si no hay Python, usar Dart dhttpd (debe estar activado)
$dart = Get-Command dart -ErrorAction SilentlyContinue
if ($dart) {
    # Activar dhttpd globalmente si no está instalado
    try {
        dart pub global activate dhttpd > $null 2>&1
    } catch { }
    Write-Host "Usando dhttpd (Dart) para servir"
    dhttpd --path $webDir --port 8080
    exit $LASTEXITCODE
}

Write-Error "Ni Python ni Dart están disponibles. Instale Python o Dart para servir la app."
exit 1
