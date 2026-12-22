hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
echo "== endpoints.txt"; Get-Content "$d\Endpoints\endpoints.txt"
echo "== dir listing"; Get-ChildItem $d -Force | ForEach-Object { "$($_.Mode) $($_.Name) $($_.LastWriteTime)" }
echo "== trace newest"; $f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1; $f.Name; Get-Content $f.FullName -Tail 80 | Select-Object -Last 50
echo DONE