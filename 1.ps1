taskkill /F /IM tor.exe 2>$null
& "$([Environment]::GetFolderPath('Desktop'))\Tor Browser\Browser\TorBrowser\Tor\tor.exe" --SocksPort 9150
