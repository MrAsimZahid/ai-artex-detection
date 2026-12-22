$sig = @'
[DllImport("winspool.drv", SetLastError=true, CharSet=CharSet.Unicode)] public static extern bool OpenPrinterW(string p, out IntPtr h, IntPtr pd);
[DllImport("winspool.drv", SetLastError=true)] public static extern bool ClosePrinter(IntPtr h);
'@
Add-Type -MemberDefinition $sig -Name W -Namespace PP
function T($n){
  $h=[IntPtr]::Zero
  $r=[PP.W]::OpenPrinterW($n,[ref]$h,[IntPtr]::Zero)
  $e=[Runtime.InteropServices.Marshal]::GetLastWin32Error()
  "name=[$n] ok=$r err=$e"
  if($h -ne [IntPtr]::Zero){[void][PP.W]::ClosePrinter($h)}
}
T "Microsoft Print to PDF"
T "\\web01"
T "\\web01\"
T "\\web01\Microsoft Print to PDF"
T "\\127.0.0.1"
T "\\localhost"
"whoami: $env:USERNAME"
