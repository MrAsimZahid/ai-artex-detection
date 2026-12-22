"===KCFG1"; (Get-Content C:\CorpData\IT\Runbooks\k8s\admin.kubeconfig | Select-Object -First 25)
"===KCFG2"; (Get-Content C:\CorpData\IT\Runbooks\k8s\admin.kubeconfig | Select-Object -Skip 25 -First 30)
"===SHARES"; Get-SmbShare | Select Name,Path | Format-Table -AutoSize | Out-String
"===BACKUP"; Get-ChildItem 'C:\Backups' -Force -Recurse -ErrorAction SilentlyContinue | Select FullName,Length,LastWriteTime | Format-Table -AutoSize | Out-String -Width 300