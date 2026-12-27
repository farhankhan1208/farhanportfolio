# Wraps farhan-khan.html (the artifact source) into a standalone index.html for any static host.
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$body = Get-Content (Join-Path $dir 'farhan-khan.html') -Raw -Encoding utf8
$head = @'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<link rel="icon" href="assets/logo-mark.svg" type="image/svg+xml">
'@
# Head-level tags (title, metas, links, style) stay in <head>; everything from the first element after </style> goes in <body>.
$split = $body.IndexOf('</style>') + '</style>'.Length
$html = $head + $body.Substring(0, $split) + "`n</head>`n<body>`n" + $body.Substring($split) + "`n</body>`n</html>`n"
[IO.File]::WriteAllText((Join-Path $dir 'index.html'), $html, (New-Object Text.UTF8Encoding $false))
'index.html written'
