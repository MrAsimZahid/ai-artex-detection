$dir='C:\Temp\scim3'
$hits=@()
Get-ChildItem $dir -Recurse -File | Where-Object {$_.Length -lt 6000000} | ForEach-Object {
  try {
    $b=[System.IO.File]::ReadAllBytes($_.FullName); $a=[System.Text.Encoding]::ASCII.GetString($b)
    if($a.Contains('pap_connector')){ $hits += $_.FullName }
  } catch {}
}
"hits=$($hits.Count)"; $hits
"== all files containing 'pap' in NAME in extract"
Get-ChildItem $dir -Recurse -File | Where-Object {$_.Name -match 'pap'} | ForEach-Object { $_.FullName }
"== native-ish"
Get-ChildItem $dir -Recurse -File | Where-Object {$_.Extension -in '.lib','.node','.dll' -and ($_.Name -match 'connector|rust')} | ForEach-Object { $_.FullName }
"DONE"