@echo off
(
echo === whoami ===
whoami
echo === open C$ ===
dir \\dc01\C$ | findstr /i "Windows Users Program"
echo === write marker to dc01 C$ ===
echo DA-PTH-OK %DATE% %TIME% > \\dc01\C$\Windows\Temp\artex_da_marker.txt
echo write_rc=%errorlevel%
type \\dc01\C$\Windows\Temp\artex_da_marker.txt
echo === SCM query on dc01 ===
sc \\dc01 query type= service state= active | findstr /i "SERVICE_NAME"
echo === read DC registry ===
reg query \\dc01\HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName /v ComputerName
) > C:\Temp\pth_out.txt 2>&1
