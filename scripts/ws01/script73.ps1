(Test-NetConnection -ComputerName 10.10.1.20 -Port 80 -WarningAction SilentlyContinue).TcpTestSucceeded
(Test-NetConnection -ComputerName 10.10.1.20 -Port 135 -WarningAction SilentlyContinue).TcpTestSucceeded
test-path C:\Windows\System32\curl.exe