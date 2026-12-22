"=== KIRBIB64"
[Convert]::ToBase64String([IO.File]::ReadAllBytes('C:\Temp\ad4.kirbi'))
"=== PFXB64"
[Convert]::ToBase64String([IO.File]::ReadAllBytes('C:\Temp\ad4.pfx'))