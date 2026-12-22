$b=[Convert]::FromBase64String('<base64>')
[IO.File]::WriteAllBytes('C:\Temp\job.ps1',$b); & powershell -NoProfile -ExecutionPolicy Bypass -File C:\Temp\job.ps1 2>&1 | Out-String