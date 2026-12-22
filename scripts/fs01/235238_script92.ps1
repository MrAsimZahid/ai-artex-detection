$kc=Get-Content C:\CorpData\IT\Runbooks\k8s\admin.kubeconfig -Raw
foreach($n in 'client-certificate-data','client-key-data','certificate-authority-data'){
 $l=($kc -split "`n" | ?{ $_ -match $n }) | Select -First 1
 "B64:$n=" + (($l -split ':\s*',2)[1]).Trim()
}