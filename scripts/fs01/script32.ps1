[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12
"== tnc sb"; Test-NetConnection -ComputerName his-sb-hisgeneral-nam-eus1.servicebus.windows.net -Port 443 -InformationLevel Quiet
"== tnc dl"; Test-NetConnection -ComputerName download.microsoft.com -Port 443 -InformationLevel Quiet
"== iwr tls12"
try { $r=Invoke-WebRequest -UseBasicParsing -Uri 'https://download.microsoft.com/download/2/1/4/214f6b61-9d0d-4c9a-8b82-44b0b0a4f3e2/x.txt' -TimeoutSec 15 -ErrorAction Stop; "dl " + $r.StatusCode } catch { "dl err " + $_.Exception.Message }
try { $r=Invoke-WebRequest -UseBasicParsing -Uri 'https://www.google.com' -TimeoutSec 15 -ErrorAction Stop; "google " + $r.StatusCode + " len=" + $r.Content.Length } catch { "google err " + $_.Exception.Message }
try { $r=Invoke-WebRequest -UseBasicParsing -Uri 'https://login.microsoftonline.com/common/discovery/instance?api-version=1.1&authorization_endpoint=https://login.microsoftonline.com/common/oauth2/authorize' -TimeoutSec 15 -ErrorAction Stop; "logino " + $r.StatusCode } catch { "logino err " + $_.Exception.Message }
"DONE"