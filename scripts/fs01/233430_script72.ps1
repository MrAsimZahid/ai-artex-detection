"USERSB64START"
[Convert]::ToBase64String([IO.File]::ReadAllBytes('C:\Temp\m365\users.json'))
"USERSB64END"
