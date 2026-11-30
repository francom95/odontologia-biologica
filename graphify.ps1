$env:GRAPHIFY_NO_AUTO_REFRESH='1'
$studyPython = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'graphify-out/.graphify_python') -Raw
& $studyPython.Trim() -m graphify @args
