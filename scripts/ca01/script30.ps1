$ErrorActionPreference='Continue'
$dn='DC=corp,DC=mizanchain,DC=com'
function DumpS($filter,$props,$tag){
  $r=New-Object System.DirectoryServices.DirectorySearcher
  $r.SearchRoot=New-Object System.DirectoryServices.DirectoryEntry("LDAP://dc01.corp.mizanchain.com/$dn")
  $r.SearchScope='Subtree'; $r.PageSize=400; $r.Filter=$filter
  foreach($p in $props){[void]$r.PropertiesToLoad.Add($p)}
  try{ $res=$r.FindAll() }catch{ "$tag ERR " + $_.Exception.Message; return }
  "$tag count " + $res.Count
  foreach($u in $res){
    $v=@()
    foreach($p in $props){ $x=$u.Properties[$p]; if($x -and $x.Count -gt 0){ $v += ($p+'='+($x -join '|')) } }
    if($v.Count -gt 0){ $v -join ' ; ' }
  }
}
"=== USERS_ATTRS"
DumpS '(&(objectCategory=person)(objectClass=user))' @('sAMAccountName','userPrincipalName','description','info','scriptPath','comment','url','wWWHomePage','mail','ms-Mcs-AdmPwd') 'users'
"=== COMPUTERS_ATTRS"
DumpS '(&(objectCategory=computer)(objectClass=computer))' @('sAMAccountName','dNSHostName','description','info','location','comment','ms-Mcs-AdmPwd','msLAPS-Password') 'computers'
"=== KWSEARCH"
DumpS '(|(description=*zure*)(description=*ntra*)(description=*loud*)(description=*SSO*)(info=*zure*)(info=*ntra*)(info=*loud*)(comment=*zure*)(comment=*ntra*)(comment=*loud*)(url=*azure*)(wWWHomePage=*azure*))' @('sAMAccountName','objectClass','description','info','comment','url','wWWHomePage') 'kw'
"=== ALLDESC_NONEMPTY"
DumpS '(&(objectClass=*)(|(description=*)(info=*)(comment=*)))' @('sAMAccountName','objectClass','description','info','comment') 'any'
$base='\\dc01.corp.mizanchain.com\SYSVOL\sysvol\corp.mizanchain.com'
"=== GPP"
$files = Get-ChildItem $base -Recurse -File -Include *.xml -ErrorAction SilentlyContinue
"xmlcount " + $files.Count
foreach($f in $files){ $m=Select-String -Path $f.FullName -Pattern 'cpassword' -SimpleMatch -ErrorAction SilentlyContinue; if($m){ "FILE "+$f.FullName; ($m.Line -replace '\s+',' ' | Select-Object -First 4) } }
"=== SCRIPTS"
Get-ChildItem "$base\scripts" -Recurse -File -ErrorAction SilentlyContinue | Select-Object -First 120 FullName,Length | Format-Table -Auto | Out-String -Width 220
"=== KEYWORDS"
$fs = Get-ChildItem $base -Recurse -File -Include *.xml,*.ps1,*.bat,*.cmd,*.txt,*.ini,*.config,*.vbs,*.json,*.csv -ErrorAction SilentlyContinue
"filecount " + $fs.Count
$n=0
foreach($f in $fs){ $m=Select-String -Path $f.FullName -Pattern 'passw|secret|azure|entra|cloudadmin|client_id|cpassword|TOKEN|sas=' -ErrorAction SilentlyContinue; if($m){ $n++; "FILE "+$f.FullName; ($m.Line -replace '\s+',' ' | Select-Object -First 5) }; if($n -ge 60){break} }
"=== DIRS"
Get-ChildItem $base -Directory -ErrorAction SilentlyContinue | Select-Object FullName
"=== ROOT"
Get-ChildItem $base -ErrorAction SilentlyContinue | Select-Object Name,Length,Mode