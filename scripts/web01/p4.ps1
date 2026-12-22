[IO.Directory]::GetFiles("\\.\pipe\") | Where-Object { $_ -match 'spool|print|lsa' } | ForEach-Object { $_ }
$p = "\\.\pipe\spoolss"
try { $a = Get-Acl $p; $a.Access | ForEach-Object { "$($_.IdentityReference) $($_.FileSystemRights) $($_.AccessControlType)" } } catch { "ACL ERR " + $_.Exception.Message }
