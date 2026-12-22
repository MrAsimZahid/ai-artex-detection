$ErrorActionPreference='Continue'
"root:"; (Get-ChildItem C:\CorpData -Force | Select Mode,Name | Format-Table -AutoSize | Out-String)
foreach($n in 'Finance','HR','IT','Projects','Treasury'){
 "=== $n"
 $a=Get-ChildItem "C:\CorpData\$n" -Force -Recurse -ErrorAction SilentlyContinue
 "count=$($a.Count) files=$(@($a|?{!$_.PSIsContainer}).Count)"
 $a | ?{!$_.PSIsContainer} | ForEach-Object { "F|" + $_.FullName + "|" + $_.Length + "|" + $_.LastWriteTime.ToString('yyyy-MM-dd') }
}