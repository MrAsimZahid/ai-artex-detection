$ErrorActionPreference='Continue'
for($i=0;$i -lt 8;$i++){
  try{ $o=& C:\Temp\mk2.exe "version" "exit" 2>&1 | Out-String; "try$i OK len=$($o.Length)" }catch{ "try$i FAIL $($_.Exception.Message.Split([char]10)[0])" }
  Start-Sleep 5
}
"=== MPTHREATS"; (Get-MpThreatDetection -EA 0 | Select -Last 3 | % { $_.ThreatID.ToString() + ' ' + $_.Resources }) -join ' ; '
