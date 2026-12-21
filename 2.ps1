while (($u = Read-Host URL) -and $u -ne "exit") {
  $f = "$env:TEMP\page.html"
  del $f -ea 0
  $b = curl.exe -Ls --socks5-hostname 127.0.0.1:9150 -w "%{url_effective}" -o $f $u
  if (Test-Path $f) {
    $h = (gc $f -Raw -Enc UTF8) -replace '(?is)<base\b[^>]*>\s*', '' -replace '(?i)(<head[^>]*>)', "`$1<base href=`"$b`">"
    $h = $h -replace '(?is)<meta[^>]*http-equiv\s*=\s*["'']?refresh["'']?[^>]*>', ''
    $h = $h -replace '(?i)\b((?:window|document)\.)?location(\s*\.\s*(?:href|replace|assign))?\s*=', 'void 0;'
    sc $f $h -Enc UTF8
    Start-Process $f
  }
}
