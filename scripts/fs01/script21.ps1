$dir='C:\Program Files\Microsoft Azure AD Connect Provisioning Agent'
$hits=@()
Get-ChildItem $dir -Recurse -File | Where-Object {$_.Length -lt 6000000} | ForEach-Object {
  try {
    $b=[System.IO.File]::ReadAllBytes($_.FullName)
    $a=[System.Text.Encoding]::ASCII.GetString($b)
    $u=[System.Text.Encoding]::Unicode.GetString($b)
    if($a.Contains('pap_connector') -or $u.Contains('pap_connector')){ $hits += "$($_.FullName) ascii=$($a.Contains('pap_connector')) uni=$($u.Contains('pap_connector'))" }
  } catch {}
}
"hits=$($hits.Count)"; $hits
"DONE"