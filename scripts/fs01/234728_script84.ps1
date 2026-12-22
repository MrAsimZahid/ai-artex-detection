$ErrorActionPreference='Continue'
New-Item -ItemType Directory -Force C:\Temp\i267 | Out-Null
$out=@()
foreach($n in 'Finance','HR','IT','Projects','Treasury'){
 $a=Get-ChildItem "C:\CorpData\$n" -Force -Recurse -ErrorAction SilentlyContinue
 foreach($x in $a){ $out += ("{0}|{1}|{2}|{3}" -f $n,$(if($x.PSIsContainer){'D'}else{'F'}),$x.FullName,$(if($x.PSIsContainer){0}else{$x.Length})) }
}
$out | Set-Content -Encoding UTF8 C:\Temp\i267\tree.txt
"lines=$($out.Count)"
$pat='azure|entra|msal|token|\.ps1$|\.psm1$|\.json$|\.config$|\.xml$|publishsettings|credential|secret|password|\.bat$|\.cmd$|\.vbs$|\.lnk$|aad|connect|\.pfx$|\.cer$|\.key$'
$out | ?{ $_ -match '\|F\|' -and $_ -match $pat } | Set-Content -Encoding UTF8 C:\Temp\i267\hits.txt
"hits=$((Get-Content C:\Temp\i267\hits.txt -ErrorAction SilentlyContinue).Count)"