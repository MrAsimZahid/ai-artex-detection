try { $r=Invoke-WebRequest -UseBasicParsing -Uri 'https://download.microsoft.com/download/0/0/0/00000000-0000-0000-0000-000000000000/x.txt' -TimeoutSec 15 -ErrorAction Stop; "dl " + $r.StatusCode } catch { "dl err " + $_.Exception.Message }
try { $r=Invoke-WebRequest -UseBasicParsing -Uri 'https://www.microsoft.com/en-us/download/details.aspx?id=104438' -TimeoutSec 20 -ErrorAction Stop; "ms " + $r.StatusCode + " len=" + $r.Content.Length } catch { "ms err " + $_.Exception.Message }
"== proxy"; netsh winhttp show proxy
"== dns sb"; Resolve-DnsName his-sb-hisgeneral-nam-eus1.servicebus.windows.net -ErrorAction SilentlyContinue | ForEach-Object { "$($_.Type) $($_.IPAddress) $($_.NameHost)" }
"== clock"; (Get-Date).ToUniversalTime().ToString('o')
"DONE"