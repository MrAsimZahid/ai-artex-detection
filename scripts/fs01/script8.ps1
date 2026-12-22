function Dump($msi,$label){
  "== $label $msi"
  try {
    $i = New-Object -ComObject WindowsInstaller.Installer
    $db = $i.GetType().InvokeMember('OpenDatabase','InvokeMethod',$null,$i,@($msi,0))
    $v = $i.GetType().InvokeMember('StringData','GetProperty',$null,$i,@(1))
    $q = "SELECT File,FileName,FileSize,Version FROM File"
    $view = $db.GetType().InvokeMember('OpenView','InvokeMethod',$null,$db,@(0))
    $view.GetType().InvokeMember('Execute','InvokeMethod',$null,$view,$null)
    while($true){
      $rec = $view.GetType().InvokeMember('Fetch','InvokeMethod',$null,$view,$null)
      if($rec -eq $null){break}
      $f = $rec.GetType().InvokeMember('StringData','GetProperty',$null,$rec,@(1))
      $s = $rec.GetType().InvokeMember('StringData','GetProperty',$null,$rec,@(2))
      $z = $rec.GetType().InvokeMember('StringData','GetProperty',$null,$rec,@(3))
      $ver = $rec.GetType().InvokeMember('StringData','GetProperty',$null,$rec,@(4))
      if($f -match 'pap|rust|connector_lib'){ "$f | $s | $z | $ver" }
    }
    "== property"
    $pv=$db.GetType().InvokeMember('OpenView','InvokeMethod',$null,$db,@("SELECT Property,Value FROM Property WHERE Property='ProductName' OR Property='ProductCode' OR Property='ProductVersion'"))
    $pv.GetType().InvokeMember('Execute','InvokeMethod',$null,$pv,$null)
    while($true){ $r=$pv.GetType().InvokeMember('Fetch','InvokeMethod',$null,$pv,$null); if($r -eq $null){break}; $r.GetType().InvokeMember('StringData','GetProperty',$null,$r,@(1)).ToString()+'='+$r.GetType().InvokeMember('StringData','GetProperty',$null,$r,@(2)).ToString() }
  } catch { "ERR $($_.Exception.Message)" }
  "DONE-$label"
}
Dump 'C:\ProgramData\Package Cache\{09BF923B-CBE8-4E80-BD38-9FB5EA4B0B8B}v1.1.2509.0\Microsoft.SCIM.Provisioning.Setup.msi' 'cache'
Dump 'C:\Temp\scim\Microsoft.SCIM.Provisioning.Setup.msi' 'staged'
"DONE"