$f = [IO.Directory]::GetFiles("\\.\pipe\")
"count=" + $f.Count
$f | Select-Object -First 40
