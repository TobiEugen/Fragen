# Baut index.html (fuer GitHub Pages) aus fragen.html (Quelle fuer die Claude-Version).
# fragen.html enthaelt nur den Seiteninhalt; claude.ai ergaenzt Kopf und Grundstil selbst.
# Fuer GitHub Pages wird hier ein vollstaendiges HTML-Dokument daraus.
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$body = [System.IO.File]::ReadAllText((Join-Path $here 'fragen.html'), [System.Text.Encoding]::UTF8)
$head = @'
<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<meta name="apple-mobile-web-app-title" content="Fragen">
<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px system-ui,-apple-system,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>
</head>
<body>
'@
$out = $head + $body + "`n</body>`n</html>`n"
[System.IO.File]::WriteAllText((Join-Path $here 'index.html'), $out, (New-Object System.Text.UTF8Encoding($false)))
Write-Output 'index.html gebaut'
