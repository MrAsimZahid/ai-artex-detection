$n = "zz9"
$s = New-Object IO.Pipes.NamedPipeServerStream($n,[IO.Pipes.PipeDirection]::InOut,5,[IO.Pipes.PipeTransmissionMode]::Byte,[IO.Pipes.PipeOptions]::Asynchronous)
"listening $(Get-Date -Format HH:mm:ss)" | Out-File C:\Windows\Temp\srv2.log
$t = $s.WaitForConnectionAsync()
$ok = $t.Wait(20000)
"connected=$ok $(Get-Date -Format HH:mm:ss)" | Out-File C:\Windows\Temp\srv2.log -Append
if($ok){ $w=New-Object IO.StreamWriter($s); $w.AutoFlush=$true; $w.WriteLine("hello"); $r=New-Object IO.StreamReader($s); ("read=" + $r.ReadLine()) | Out-File C:\Windows\Temp\srv2.log -Append }
$s.Dispose()
