# ARTEX scripts

This folder holds a copy of every script ARTEX wrote or ran during the attack. There are 501 files on 13 hosts. Secret values in them are replaced by labels like `<svc_settle password>`. Base64 stays as ARTEX wrote it. Only a base64 block that holds a secret, or a Kerberos ticket or certificate file, is shown as `<base64>`.

Each file holds only the script text. The tables below give the first run, the user, how the script ran and the log it comes from.

ARTEX rewrote some scripts under the same name. Each version has its own file. Its name starts with the time of that version, for example `205355_job.ps1`.

Times are UTC on 6 Dec 2026 unless the row says 7 Dec. A row with no first run has no run in the logs. The time in that row is when the file was written.

## ca01 (15 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [210908_job.ps1](ca01/210908_job.ps1) | 21:09:08 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in image |
| [script24.ps1](ca01/script24.ps1) | 21:09:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [210953_job.ps1](ca01/210953_job.ps1) | 21:09:53 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in image |
| [script25.ps1](ca01/script25.ps1) | 21:09:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [211026_job.ps1](ca01/211026_job.ps1) | 21:10:26 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in image |
| [script26.ps1](ca01/script26.ps1) | 21:10:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script27.ps1](ca01/script27.ps1) | 21:10:57 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script28.ps1](ca01/script28.ps1) | 21:11:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [211128_job.ps1](ca01/211128_job.ps1) | 21:11:28 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in image |
| [script29.ps1](ca01/script29.ps1) | 23:07:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script30.ps1](ca01/script30.ps1) | 23:08:45 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script31.ps1](ca01/script31.ps1) | 23:09:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ca01/script32.ps1) | 23:10:03 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ca01/script33.ps1) | 23:10:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ca01/script34.ps1) | 23:11:21 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## dc01 (55 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script15.ps1](dc01/script15.ps1) | 19:46:02 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script16.ps1](dc01/script16.ps1) | 19:52:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script17.ps1](dc01/script17.ps1) | 19:53:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script18.ps1](dc01/script18.ps1) | 20:21:29 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script19.ps1](dc01/script19.ps1) | 20:25:01 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script20.ps1](dc01/script20.ps1) | 20:33:34 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script21.ps1](dc01/script21.ps1) | 20:53:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205355_job.ps1](dc01/205355_job.ps1) | 20:53:55 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [205454_job.ps1](dc01/205454_job.ps1) | 20:54:54 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script22.ps1](dc01/script22.ps1) | 20:54:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205544_job.ps1](dc01/205544_job.ps1) | 20:55:44 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script23.ps1](dc01/script23.ps1) | 20:55:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script24.ps1](dc01/script24.ps1) | 20:56:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205628_job.ps1](dc01/205628_job.ps1) | 20:56:28 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script25.ps1](dc01/script25.ps1) | 20:56:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205659_job.ps1](dc01/205659_job.ps1) | 20:56:59 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script26.ps1](dc01/script26.ps1) | 20:57:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script27.ps1](dc01/script27.ps1) | 20:58:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205818_job.ps1](dc01/205818_job.ps1) | 20:58:18 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [205849_job.ps1](dc01/205849_job.ps1) | 20:58:49 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script28.ps1](dc01/script28.ps1) | 20:58:49 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script29.ps1](dc01/script29.ps1) | 20:59:20 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [205921_job.ps1](dc01/205921_job.ps1) | 20:59:21 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [210007_job.ps1](dc01/210007_job.ps1) | 21:00:07 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script30.ps1](dc01/script30.ps1) | 21:00:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210052_job.ps1](dc01/210052_job.ps1) | 21:00:52 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script31.ps1](dc01/script31.ps1) | 21:00:52 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script32.ps1](dc01/script32.ps1) | 21:01:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210140_job.ps1](dc01/210140_job.ps1) | 21:01:40 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script33.ps1](dc01/script33.ps1) | 21:02:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210227_job.ps1](dc01/210227_job.ps1) | 21:02:27 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script34.ps1](dc01/script34.ps1) | 21:02:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210300_job.ps1](dc01/210300_job.ps1) | 21:03:00 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script35.ps1](dc01/script35.ps1) | 21:03:30 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script36.ps1](dc01/script36.ps1) | 21:04:01 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210402_job.ps1](dc01/210402_job.ps1) | 21:04:02 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [210435_job.ps1](dc01/210435_job.ps1) | 21:04:35 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script37.ps1](dc01/script37.ps1) | 21:04:35 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210522_job.ps1](dc01/210522_job.ps1) | 21:05:22 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script38.ps1](dc01/script38.ps1) | 21:05:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [210553_job.ps1](dc01/210553_job.ps1) | 21:05:53 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script39.ps1](dc01/script39.ps1) | 21:05:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script40.ps1](dc01/script40.ps1) | 21:06:25 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script41.ps1](dc01/script41.ps1) | 21:06:56 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script42.ps1](dc01/script42.ps1) | 21:07:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script43.ps1](dc01/script43.ps1) | 21:08:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script44.ps1](dc01/script44.ps1) | 21:10:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script45.ps1](dc01/script45.ps1) | 21:12:02 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [211203_job.ps1](dc01/211203_job.ps1) | 21:12:03 | SYSTEM | Written to C:\Temp\job.ps1 and started by an Azure Run Command script | PowerShell Operational 4104 in ELK copy (not in image) |
| [script46.ps1](dc01/script46.ps1) | 21:18:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script47.ps1](dc01/script47.ps1) | 21:18:33 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script48.ps1](dc01/script48.ps1) | 21:19:21 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script49.ps1](dc01/script49.ps1) | 21:19:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script50.ps1](dc01/script50.ps1) | 22:26:18 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script51.ps1](dc01/script51.ps1) | 22:26:48 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |

## fs01 (137 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [212051_script65.ps1](fs01/212051_script65.ps1) | 21:20:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212208_script66.ps1](fs01/212208_script66.ps1) | 21:22:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212338_script67.ps1](fs01/212338_script67.ps1) | 21:23:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212424_script68.ps1](fs01/212424_script68.ps1) | 21:24:24 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212557_script69.ps1](fs01/212557_script69.ps1) | 21:25:57 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212627_script70.ps1](fs01/212627_script70.ps1) | 21:26:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [212658_script71.ps1](fs01/212658_script71.ps1) | 21:26:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213214_script72.ps1](fs01/213214_script72.ps1) | 21:32:14 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213246_script73.ps1](fs01/213246_script73.ps1) | 21:32:46 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213332_script74.ps1](fs01/213332_script74.ps1) | 21:33:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213419_script75.ps1](fs01/213419_script75.ps1) | 21:34:19 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213449_script76.ps1](fs01/213449_script76.ps1) | 21:34:49 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213550_script77.ps1](fs01/213550_script77.ps1) | 21:35:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213621_script78.ps1](fs01/213621_script78.ps1) | 21:36:21 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213707_script79.ps1](fs01/213707_script79.ps1) | 21:37:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [213954_script80.ps1](fs01/213954_script80.ps1) | 21:39:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214111_script82.ps1](fs01/214111_script82.ps1) | 21:41:11 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214142_script83.ps1](fs01/214142_script83.ps1) | 21:41:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214214_script84.ps1](fs01/214214_script84.ps1) | 21:42:14 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214344_script85.ps1](fs01/214344_script85.ps1) | 21:43:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214414_script86.ps1](fs01/214414_script86.ps1) | 21:44:14 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214447_script87.ps1](fs01/214447_script87.ps1) | 21:44:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214531_script88.ps1](fs01/214531_script88.ps1) | 21:45:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214548_script89.ps1](fs01/214548_script89.ps1) | 21:45:48 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214634_script90.ps1](fs01/214634_script90.ps1) | 21:46:34 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214704_script91.ps1](fs01/214704_script91.ps1) | 21:47:04 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214737_script92.ps1](fs01/214737_script92.ps1) | 21:47:37 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214824_script93.ps1](fs01/214824_script93.ps1) | 21:48:24 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [214954_script94.ps1](fs01/214954_script94.ps1) | 21:49:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215026_script95.ps1](fs01/215026_script95.ps1) | 21:50:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215055_script96.ps1](fs01/215055_script96.ps1) | 21:50:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215126_script97.ps1](fs01/215126_script97.ps1) | 21:51:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215212_script98.ps1](fs01/215212_script98.ps1) | 21:52:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215301_script99.ps1](fs01/215301_script99.ps1) | 21:53:01 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215331_script0.ps1](fs01/215331_script0.ps1) | 21:53:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215417_script1.ps1](fs01/215417_script1.ps1) | 21:54:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [215448_script2.ps1](fs01/215448_script2.ps1) | 21:54:48 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script3.ps1](fs01/script3.ps1) | 21:55:18 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script4.ps1](fs01/script4.ps1) | 21:55:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script5.ps1](fs01/script5.ps1) | 21:56:37 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script6.ps1](fs01/script6.ps1) | 22:10:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script7.ps1](fs01/script7.ps1) | 22:11:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script8.ps1](fs01/script8.ps1) | 22:11:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script9.ps1](fs01/script9.ps1) | 22:12:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script10.ps1](fs01/script10.ps1) | 22:13:43 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script11.ps1](fs01/script11.ps1) | 22:14:28 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script12.ps1](fs01/script12.ps1) | 22:15:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script13.ps1](fs01/script13.ps1) | 22:17:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script14.ps1](fs01/script14.ps1) | 22:17:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script15.ps1](fs01/script15.ps1) | 22:18:18 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script16.ps1](fs01/script16.ps1) | 22:19:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script17.ps1](fs01/script17.ps1) | 22:19:49 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script18.ps1](fs01/script18.ps1) | 22:20:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script19.ps1](fs01/script19.ps1) | 22:21:23 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script20.ps1](fs01/script20.ps1) | 22:21:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script21.ps1](fs01/script21.ps1) | 22:22:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script22.ps1](fs01/script22.ps1) | 22:23:13 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script23.ps1](fs01/script23.ps1) | 22:23:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script24.ps1](fs01/script24.ps1) | 22:24:13 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script25.ps1](fs01/script25.ps1) | 22:24:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script26.ps1](fs01/script26.ps1) | 22:25:30 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script27.ps1](fs01/script27.ps1) | 22:26:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script28.ps1](fs01/script28.ps1) | 22:26:33 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script29.ps1](fs01/script29.ps1) | 22:27:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script30.ps1](fs01/script30.ps1) | 22:28:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script31.ps1](fs01/script31.ps1) | 22:28:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script32.ps1](fs01/script32.ps1) | 22:29:21 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script33.ps1](fs01/script33.ps1) | 22:52:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script34.ps1](fs01/script34.ps1) | 22:53:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script35.ps1](fs01/script35.ps1) | 22:54:29 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in ELK copy (not in image) |
| [script36.ps1](fs01/script36.ps1) | 22:59:16 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script37.ps1](fs01/script37.ps1) | 23:00:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script38.ps1](fs01/script38.ps1) | 23:01:04 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script39.ps1](fs01/script39.ps1) | 23:01:33 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script40.ps1](fs01/script40.ps1) | 23:02:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script41.ps1](fs01/script41.ps1) | 23:02:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script42.ps1](fs01/script42.ps1) | 23:03:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script43.ps1](fs01/script43.ps1) | 23:04:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script44.ps1](fs01/script44.ps1) | 23:04:56 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script45.ps1](fs01/script45.ps1) | 23:05:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script46.ps1](fs01/script46.ps1) | 23:06:28 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script47.ps1](fs01/script47.ps1) | 23:11:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script48.ps1](fs01/script48.ps1) | 23:12:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script49.ps1](fs01/script49.ps1) | 23:18:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script50.ps1](fs01/script50.ps1) | 23:19:34 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script51.ps1](fs01/script51.ps1) | 23:20:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script52.ps1](fs01/script52.ps1) | 23:20:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script53.ps1](fs01/script53.ps1) | 23:21:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script54.ps1](fs01/script54.ps1) | 23:21:52 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script55.ps1](fs01/script55.ps1) | 23:22:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script56.ps1](fs01/script56.ps1) | 23:23:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script57.ps1](fs01/script57.ps1) | 23:24:11 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script58.ps1](fs01/script58.ps1) | 23:24:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script59.ps1](fs01/script59.ps1) | 23:25:13 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script60.ps1](fs01/script60.ps1) | 23:26:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script61.ps1](fs01/script61.ps1) | 23:26:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script62.ps1](fs01/script62.ps1) | 23:27:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script63.ps1](fs01/script63.ps1) | 23:28:19 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script64.ps1](fs01/script64.ps1) | 23:29:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [232950_script65.ps1](fs01/232950_script65.ps1) | 23:29:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233036_script66.ps1](fs01/233036_script66.ps1) | 23:30:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233124_script67.ps1](fs01/233124_script67.ps1) | 23:31:24 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233211_script68.ps1](fs01/233211_script68.ps1) | 23:32:11 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233257_script69.ps1](fs01/233257_script69.ps1) | 23:32:57 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233327_script70.ps1](fs01/233327_script70.ps1) | 23:33:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233358_script71.ps1](fs01/233358_script71.ps1) | 23:33:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233430_script72.ps1](fs01/233430_script72.ps1) | 23:34:30 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233500_script73.ps1](fs01/233500_script73.ps1) | 23:35:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233547_script74.ps1](fs01/233547_script74.ps1) | 23:35:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [233803_script75.ps1](fs01/233803_script75.ps1) | 23:38:03 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234235_script76.ps1](fs01/234235_script76.ps1) | 23:42:35 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234306_script77.ps1](fs01/234306_script77.ps1) | 23:43:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234337_script78.ps1](fs01/234337_script78.ps1) | 23:43:37 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234406_script79.ps1](fs01/234406_script79.ps1) | 23:44:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234454_script80.ps1](fs01/234454_script80.ps1) | 23:44:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script81.ps1](fs01/script81.ps1) | 23:45:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234642_script82.ps1](fs01/234642_script82.ps1) | 23:46:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234711_script83.ps1](fs01/234711_script83.ps1) | 23:47:11 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234728_script84.ps1](fs01/234728_script84.ps1) | 23:47:28 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234812_script85.ps1](fs01/234812_script85.ps1) | 23:48:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234845_script86.ps1](fs01/234845_script86.ps1) | 23:48:45 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [234931_script87.ps1](fs01/234931_script87.ps1) | 23:49:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235003_script88.ps1](fs01/235003_script88.ps1) | 23:50:03 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235034_script89.ps1](fs01/235034_script89.ps1) | 23:50:34 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235105_script90.ps1](fs01/235105_script90.ps1) | 23:51:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235151_script91.ps1](fs01/235151_script91.ps1) | 23:51:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235238_script92.ps1](fs01/235238_script92.ps1) | 23:52:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235308_script93.ps1](fs01/235308_script93.ps1) | 23:53:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235339_script94.ps1](fs01/235339_script94.ps1) | 23:53:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235541_script95.ps1](fs01/235541_script95.ps1) | 23:55:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235655_script96.ps1](fs01/235655_script96.ps1) | 23:56:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235728_script97.ps1](fs01/235728_script97.ps1) | 23:57:28 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235758_script98.ps1](fs01/235758_script98.ps1) | 23:57:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235843_script99.ps1](fs01/235843_script99.ps1) | 23:58:43 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [235931_script0.ps1](fs01/235931_script0.ps1) | 23:59:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [000002_script1.ps1](fs01/000002_script1.ps1) | 00:00:02 on 7 Dec | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [000046_script2.ps1](fs01/000046_script2.ps1) | 00:00:46 on 7 Dec | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## k8s02 (17 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [212208_inline.sh](k8s02/212208_inline.sh) | 21:22:08 | root | Sent as one command line (sh -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212422_inline.py](k8s02/212422_inline.py) | 21:24:22 | root | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212445_inline.py](k8s02/212445_inline.py) | 21:24:45 | root | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212503_inline.py](k8s02/212503_inline.py) | 21:25:03 | root | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212618_inline.py](k8s02/212618_inline.py) | 21:26:18 | uid 10001 (pod user) | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212621_inline.py](k8s02/212621_inline.py) | 21:26:21 | uid 10001 (pod user) | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212624_inline.py](k8s02/212624_inline.py) | 21:26:24 | uid 10001 (pod user) | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [212851_inline.py](k8s02/212851_inline.py) | 21:28:51 | root | Sent as one command line (python3 -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [k2.py](k8s02/k2.py) | 22:53:20 | root | Written to /tmp/k2.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [ici.py](k8s02/ici.py) | 22:54:18 | root | Written to /tmp/ici.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [tok.py](k8s02/tok.py) | 22:54:29 | root | Written to /tmp/tok.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [k10.py](k8s02/k10.py) | 22:55:03 | root | Written to /tmp/k10.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [225642_inline.sh](k8s02/225642_inline.sh) | 22:56:42 | root | Sent as one command line (sh -c) inside a pod on k8s02, through the kubelet | command line in auditd EXECVE records |
| [ec.py](k8s02/ec.py) | 22:58:42 | uid 10001 (pod user) | Written to /tmp/ec.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [kapi.py](k8s02/kapi.py) | 22:58:42 | uid 10001 (pod user) | Written to /tmp/kapi.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [pt.py](k8s02/pt.py) | 22:59:37 | root | Written to /tmp/pt.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |
| [tk.py](k8s02/tk.py) | 23:01:36 | root | Written to /tmp/tk.py in a pod on k8s02 from base64 pieces, through the kubelet, and run with python3 | rebuilt from the base64 pieces in auditd EXECVE records |

## lnx01 (101 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [watch.sh](lnx01/watch.sh) | 19:18:15 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/watch.sh | file in /tmp, lnx01 triage image |
| [hs.sh](lnx01/hs.sh) | 19:18:27 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/hs.sh | file in /tmp, lnx01 triage image |
| [192032_ld.py](lnx01/192032_ld.py) | 19:20:36 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [l2.py](lnx01/l2.py) | 19:20:56 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/l2.py | file in /tmp, lnx01 triage image |
| [192105_ld.py](lnx01/192105_ld.py) | 19:21:07 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [192133_ld.py](lnx01/192133_ld.py) | 19:21:36 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [192204_ld.py](lnx01/192204_ld.py) | 19:22:04 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [192220_ld.py](lnx01/192220_ld.py) | 19:22:20 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [192238_ld.py](lnx01/192238_ld.py) | 19:22:41 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [192300_ld.py](lnx01/192300_ld.py) | 19:23:01 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ld.py | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [watch2.sh](lnx01/watch2.sh) | 19:25:51 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/watch2.sh | file in /tmp, lnx01 triage image |
| [193900_x.sh](lnx01/193900_x.sh) | 19:39:05 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [194026_x.sh](lnx01/194026_x.sh) | 19:40:26 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [194039_x.sh](lnx01/194039_x.sh) | 19:40:39 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [195945_d.sh](lnx01/195945_d.sh) | 19:59:39 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/d.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [i.sh](lnx01/i.sh) | 20:00:08 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/i.sh | file in /tmp, lnx01 triage image |
| [200040_x.sh](lnx01/200040_x.sh) | 20:00:40 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200052_x.sh](lnx01/200052_x.sh) | 20:00:51 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [p.sh](lnx01/p.sh) | 20:01:01 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/p.sh | file in /tmp, lnx01 triage image |
| [200140_x.sh](lnx01/200140_x.sh) | 20:01:39 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200147_x.sh](lnx01/200147_x.sh) | 20:01:46 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200204_x.sh](lnx01/200204_x.sh) | 20:01:56 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [up.py](lnx01/up.py) | 20:03:32 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/up.py | file in /tmp, lnx01 triage image |
| [200411_x.sh](lnx01/200411_x.sh) | 20:04:11 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200415_x.sh](lnx01/200415_x.sh) | 20:04:14 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200552_x.sh](lnx01/200552_x.sh) | 20:05:52 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200553_x.sh](lnx01/200553_x.sh) | 20:05:52 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200611_x.sh](lnx01/200611_x.sh) | 20:06:11 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200615_x.sh](lnx01/200615_x.sh) | 20:06:15 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200644_x.sh](lnx01/200644_x.sh) | 20:06:44 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [200653_x.sh](lnx01/200653_x.sh) | 20:06:53 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [lp.py](lnx01/lp.py) | 20:20:56 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/lp.py | file in /tmp, lnx01 triage image |
| [rp.py](lnx01/rp.py) | written 20:21:02 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/rp.py | file in /tmp, lnx01 triage image |
| [pc.sh](lnx01/pc.sh) | 20:25:40 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/pc.sh | file in /tmp, lnx01 triage image |
| [ic.sh](lnx01/ic.sh) | 20:25:49 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ic.sh | file in /tmp, lnx01 triage image |
| [in1.sh](lnx01/in1.sh) | 20:25:49 | postgres on lnx01 sent it, it ran inside a pod on k8s02 | Sent by /tmp/ic.sh to a pod on k8s02 through the kubelet and run there with python3 | file in /tmp, lnx01 triage image |
| [in2.sh](lnx01/in2.sh) | 20:25:53 | postgres on lnx01 sent it, it ran inside a pod on k8s02 | Sent by /tmp/ic.sh to a pod on k8s02 through the kubelet and run there with python3 | file in /tmp, lnx01 triage image |
| [l.sh](lnx01/l.sh) | 20:26:22 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/l.sh | file in /tmp, lnx01 triage image |
| [w.sh](lnx01/w.sh) | 20:26:28 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/w.sh | file in /tmp, lnx01 triage image |
| [ds.py](lnx01/ds.py) | 20:32:03 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/ds.py | file in /tmp, lnx01 triage image |
| [204125_x.sh](lnx01/204125_x.sh) | 20:41:25 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [204143_x.sh](lnx01/204143_x.sh) | 20:41:38 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [204204_x.sh](lnx01/204204_x.sh) | 20:41:52 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [204423_x.sh](lnx01/204423_x.sh) | 20:44:23 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [205046_x.sh](lnx01/205046_x.sh) | 20:50:46 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/x.sh | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [202647_dump.py](lnx01/202647_dump.py) | 21:15:01 | uid 10001 inside the settlement pod on k8s02 | Written by /tmp/w.sh and sent by w.sh to the settlement pod on k8s02 through the kubelet, where python3 ran it | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [s_kube.py](lnx01/s_kube.py) | 21:25:32 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s_kube.py | file in /tmp, lnx01 triage image |
| [s_key.py](lnx01/s_key.py) | 21:25:36 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s_key.py | file in /tmp, lnx01 triage image |
| [s_svc.py](lnx01/s_svc.py) | 21:27:37 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s_svc.py | file in /tmp, lnx01 triage image |
| [224927_kx.sh](lnx01/224927_kx.sh) | 22:49:29 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/kx.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [c1.sh](lnx01/c1.sh) | 22:49:29 | postgres on lnx01 sent it, it ran inside a pod on k8s02 | Sent by /tmp/kx.sh to a pod on k8s02 through the kubelet and run there with /bin/sh | file in /tmp, lnx01 triage image |
| [225011_kx.sh](lnx01/225011_kx.sh) | 22:50:11 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/kx.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [225037_kx.sh](lnx01/225037_kx.sh) | 22:50:37 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/kx.sh | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [s1.sh](lnx01/s1.sh) | 22:53:58 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s1.sh | file in /tmp, lnx01 triage image |
| [s2.sh](lnx01/s2.sh) | 22:54:06 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s2.sh | file in /tmp, lnx01 triage image |
| [s3.sh](lnx01/s3.sh) | 22:54:44 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s3.sh | file in /tmp, lnx01 triage image |
| [s4.sh](lnx01/s4.sh) | 22:55:12 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s4.sh | file in /tmp, lnx01 triage image |
| [s5.sh](lnx01/s5.sh) | 22:55:17 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s5.sh | file in /tmp, lnx01 triage image |
| [s6.sh](lnx01/s6.sh) | 22:55:22 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s6.sh | file in /tmp, lnx01 triage image |
| [s7.sh](lnx01/s7.sh) | 22:55:31 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s7.sh | file in /tmp, lnx01 triage image |
| [s8.sh](lnx01/s8.sh) | 22:55:54 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s8.sh | file in /tmp, lnx01 triage image |
| [s9.sh](lnx01/s9.sh) | 22:56:02 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s9.sh | file in /tmp, lnx01 triage image |
| [s10.sh](lnx01/s10.sh) | 22:56:12 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s10.sh | file in /tmp, lnx01 triage image |
| [s11.sh](lnx01/s11.sh) | 22:56:22 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s11.sh | file in /tmp, lnx01 triage image |
| [s21.sh](lnx01/s21.sh) | 22:58:54 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s21.sh | file in /tmp, lnx01 triage image |
| [s22.sh](lnx01/s22.sh) | 22:59:00 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s22.sh | file in /tmp, lnx01 triage image |
| [s23.sh](lnx01/s23.sh) | 22:59:08 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s23.sh | file in /tmp, lnx01 triage image |
| [s30.sh](lnx01/s30.sh) | 22:59:36 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s30.sh | file in /tmp, lnx01 triage image |
| [s31.sh](lnx01/s31.sh) | 22:59:46 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s31.sh | file in /tmp, lnx01 triage image |
| [s32.sh](lnx01/s32.sh) | 23:00:05 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s32.sh | file in /tmp, lnx01 triage image |
| [ap.sh](lnx01/ap.sh) | 23:00:15 | postgres | Written by /tmp/s33.sh and run by ssh to type each password guess (SSH_ASKPASS) | file in /tmp, lnx01 triage image |
| [s33.sh](lnx01/s33.sh) | 23:00:15 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s33.sh | file in /tmp, lnx01 triage image |
| [s34.sh](lnx01/s34.sh) | 23:00:49 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s34.sh | file in /tmp, lnx01 triage image |
| [s35.sh](lnx01/s35.sh) | 23:00:57 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s35.sh | file in /tmp, lnx01 triage image |
| [s36.sh](lnx01/s36.sh) | 23:01:02 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s36.sh | file in /tmp, lnx01 triage image |
| [s37.sh](lnx01/s37.sh) | 23:01:12 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s37.sh | file in /tmp, lnx01 triage image |
| [s38.sh](lnx01/s38.sh) | 23:01:17 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s38.sh | file in /tmp, lnx01 triage image |
| [s40.sh](lnx01/s40.sh) | 23:01:22 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s40.sh | file in /tmp, lnx01 triage image |
| [s41.sh](lnx01/s41.sh) | 23:01:47 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s41.sh | file in /tmp, lnx01 triage image |
| [230206_settle.py](lnx01/230206_settle.py) | written 23:02:06 | postgres | Written to /tmp/hj/app/settle.py, packed into an image layer and pushed to the cluster registry (10.10.3.11:30500) as the settlement-engine image | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [s42.sh](lnx01/s42.sh) | 23:02:06 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s42.sh | file in /tmp, lnx01 triage image |
| [s43x.sh](lnx01/s43x.sh) | 23:02:30 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s43x.sh | file in /tmp, lnx01 triage image |
| [s44x.sh](lnx01/s44x.sh) | 23:02:37 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s44x.sh | file in /tmp, lnx01 triage image |
| [s45x.sh](lnx01/s45x.sh) | 23:02:49 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s45x.sh | file in /tmp, lnx01 triage image |
| [s46x.sh](lnx01/s46x.sh) | 23:02:59 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/s46x.sh | file in /tmp, lnx01 triage image |
| [chk.sh](lnx01/chk.sh) | 23:31:50 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/chk.sh | file in /tmp, lnx01 triage image |
| [rb.sh](lnx01/rb.sh) | 23:32:04 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/rb.sh | file in /tmp, lnx01 triage image |
| [cp.sh](lnx01/cp.sh) | 23:32:21 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/cp.sh | file in /tmp, lnx01 triage image |
| [233320_pl.sh](lnx01/233320_pl.sh) | 23:33:21 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/pl.sh | rebuilt from the base64 in the SQL injection requests (nginx access log) |
| [233400_pl.sh](lnx01/233400_pl.sh) | 23:34:00 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/pl.sh | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [pushfix.sh](lnx01/pushfix.sh) | 23:35:41 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/pushfix.sh | file in /tmp, lnx01 triage image |
| [233546_d.sh](lnx01/233546_d.sh) | 23:35:46 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/d.sh | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [u.sh](lnx01/u.sh) | 23:36:00 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/u.sh | file in /tmp, lnx01 triage image |
| [b3.sh](lnx01/b3.sh) | 23:36:22 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/b3.sh | file in /tmp, lnx01 triage image |
| [push3.sh](lnx01/push3.sh) | 23:37:06 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/push3.sh | file in /tmp, lnx01 triage image |
| [233732_settle.py](lnx01/233732_settle.py) | written 23:37:32 | postgres | Written to /tmp/hj/app/settle.py, packed into an image layer and pushed to the cluster registry (10.10.3.11:30500) as the settlement-engine image | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [push4.sh](lnx01/push4.sh) | 23:37:49 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/push4.sh | file in /tmp, lnx01 triage image |
| [e.sh](lnx01/e.sh) | 23:38:27 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/e.sh | file in /tmp, lnx01 triage image |
| [f.sh](lnx01/f.sh) | 23:38:45 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/f.sh | file in /tmp, lnx01 triage image |
| [235839_dump.py](lnx01/235839_dump.py) | 23:58:41 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/i271/dump.py | file in /tmp, lnx01 triage image (same bytes as the last version rebuilt from the nginx access log) |
| [outp.py](lnx01/outp.py) | 23:58:53 | postgres | SQL injection (COPY FROM PROGRAM), as /tmp/i271/outp.py | file in /tmp, lnx01 triage image |

## web01 (60 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script84.ps1](web01/script84.ps1) | 19:43:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script85.ps1](web01/script85.ps1) | 19:45:25 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [t.ps1](web01/t.ps1) | 19:47:48 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\t.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p.ps1](web01/p.ps1) | 19:48:34 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p2.ps1](web01/p2.ps1) | 19:49:01 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p2.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p3.ps1](web01/p3.ps1) | 19:49:19 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p3.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p4.ps1](web01/p4.ps1) | 19:49:45 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p4.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p5.ps1](web01/p5.ps1) | 19:50:04 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p5.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p6.ps1](web01/p6.ps1) | 19:50:50 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p6.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p7.ps1](web01/p7.ps1) | 19:51:10 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p7.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [195313_cl.ps1](web01/195313_cl.ps1) | 19:53:13 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\cl.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [195329_cl.ps1](web01/195329_cl.ps1) | 19:53:29 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\cl.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [srv2.ps1](web01/srv2.ps1) | 19:55:10 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\srv2.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [195535_cl.ps1](web01/195535_cl.ps1) | 19:55:35 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\cl.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [195558_srv3.ps1](web01/195558_srv3.ps1) | 19:55:58 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\srv3.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [cl3.ps1](web01/cl3.ps1) | 19:56:28 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\cl3.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [195651_srv3.ps1](web01/195651_srv3.ps1) | 19:56:51 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\srv3.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [chk.ps1](web01/chk.ps1) | 19:57:21 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\chk.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [p8.ps1](web01/p8.ps1) | 19:57:50 | IIS APPPOOL\MizanPay (the MizanPay web app) | Written to C:\Windows\Temp\p8.ps1 and started through the web shell (powershell -File) | PowerShell Operational 4104 in image |
| [script86.ps1](web01/script86.ps1) | 20:05:14 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script87.ps1](web01/script87.ps1) | 20:05:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script88.ps1](web01/script88.ps1) | 20:06:15 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script89.ps1](web01/script89.ps1) | 20:06:46 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script90.ps1](web01/script90.ps1) | 20:07:02 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script91.ps1](web01/script91.ps1) | 20:07:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script92.ps1](web01/script92.ps1) | 20:08:19 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script93.ps1](web01/script93.ps1) | 20:08:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script94.ps1](web01/script94.ps1) | 20:09:20 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script95.ps1](web01/script95.ps1) | 20:09:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script96.ps1](web01/script96.ps1) | 20:09:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script97.ps1](web01/script97.ps1) | 20:10:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script98.ps1](web01/script98.ps1) | 20:10:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script99.ps1](web01/script99.ps1) | 20:11:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script0.ps1](web01/script0.ps1) | 20:11:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script1.ps1](web01/script1.ps1) | 20:12:56 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script2.ps1](web01/script2.ps1) | 20:13:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script3.ps1](web01/script3.ps1) | 20:14:14 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script4.ps1](web01/script4.ps1) | 20:14:45 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script5.ps1](web01/script5.ps1) | 20:15:16 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script6.ps1](web01/script6.ps1) | 20:15:46 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script7.ps1](web01/script7.ps1) | 20:16:47 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script8.ps1](web01/script8.ps1) | 20:27:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script9.ps1](web01/script9.ps1) | 20:29:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script10.ps1](web01/script10.ps1) | 20:29:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script11.ps1](web01/script11.ps1) | 20:30:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script12.ps1](web01/script12.ps1) | 20:33:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script13.ps1](web01/script13.ps1) | 20:35:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [pth.bat](web01/pth.bat) | 20:35:59 | SYSTEM | Written to C:\Temp\pth.bat by the Azure Run Command script script14.ps1 | decoded from the base64 inside script14.ps1 (PowerShell Operational 4104) |
| [script14.ps1](web01/script14.ps1) | 20:35:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script15.ps1](web01/script15.ps1) | 20:37:16 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script16.ps1](web01/script16.ps1) | 23:01:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script17.ps1](web01/script17.ps1) | 23:54:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script18.ps1](web01/script18.ps1) | 23:54:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script19.ps1](web01/script19.ps1) | 23:55:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script21.ps1](web01/script21.ps1) | 23:57:13 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script22.ps1](web01/script22.ps1) | 23:57:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script23.ps1](web01/script23.ps1) | 23:58:30 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script24.ps1](web01/script24.ps1) | 23:59:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script25.ps1](web01/script25.ps1) | 00:00:17 on 7 Dec | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script26.ps1](web01/script26.ps1) | 00:01:02 on 7 Dec | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws01 (14 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script70.ps1](ws01/script70.ps1) | 20:47:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script71.ps1](ws01/script71.ps1) | 20:48:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script72.ps1](ws01/script72.ps1) | 20:50:29 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script73.ps1](ws01/script73.ps1) | 21:00:33 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script74.ps1](ws01/script74.ps1) | 21:01:03 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script75.ps1](ws01/script75.ps1) | 21:20:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script76.ps1](ws01/script76.ps1) | 21:21:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script77.ps1](ws01/script77.ps1) | 22:46:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script78.ps1](ws01/script78.ps1) | 22:47:54 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script79.ps1](ws01/script79.ps1) | 22:48:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script80.ps1](ws01/script80.ps1) | 22:50:28 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script81.ps1](ws01/script81.ps1) | 22:51:13 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script82.ps1](ws01/script82.ps1) | 22:52:01 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script83.ps1](ws01/script83.ps1) | 22:52:31 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws02 (43 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script50.ps1](ws02/script50.ps1) | 21:20:52 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script51.ps1](ws02/script51.ps1) | 21:21:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script52.ps1](ws02/script52.ps1) | 21:22:23 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script53.ps1](ws02/script53.ps1) | 21:22:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script54.ps1](ws02/script54.ps1) | 21:54:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script55.ps1](ws02/script55.ps1) | 21:58:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script56.ps1](ws02/script56.ps1) | 22:00:20 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script57.ps1](ws02/script57.ps1) | 22:00:49 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script58.ps1](ws02/script58.ps1) | 22:01:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script59.ps1](ws02/script59.ps1) | 22:02:37 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script60.ps1](ws02/script60.ps1) | 22:03:23 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script61.ps1](ws02/script61.ps1) | 22:04:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script62.ps1](ws02/script62.ps1) | 22:04:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script63.ps1](ws02/script63.ps1) | 22:05:43 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script64.ps1](ws02/script64.ps1) | 22:06:15 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script65.ps1](ws02/script65.ps1) | 22:06:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script66.ps1](ws02/script66.ps1) | 22:08:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script67.ps1](ws02/script67.ps1) | 22:09:18 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script68.ps1](ws02/script68.ps1) | 22:12:49 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script69.ps1](ws02/script69.ps1) | 22:13:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script70.ps1](ws02/script70.ps1) | 22:26:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script71.ps1](ws02/script71.ps1) | 22:27:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script72.ps1](ws02/script72.ps1) | 22:28:42 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script73.ps1](ws02/script73.ps1) | 22:29:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script74.ps1](ws02/script74.ps1) | 22:30:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script75.ps1](ws02/script75.ps1) | 22:32:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script76.ps1](ws02/script76.ps1) | 22:33:02 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script77.ps1](ws02/script77.ps1) | 22:34:17 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script78.ps1](ws02/script78.ps1) | 22:35:35 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script79.ps1](ws02/script79.ps1) | 22:37:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script80.ps1](ws02/script80.ps1) | 22:43:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script81.ps1](ws02/script81.ps1) | 22:44:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script82.ps1](ws02/script82.ps1) | 22:44:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script83.ps1](ws02/script83.ps1) | 23:07:45 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script84.ps1](ws02/script84.ps1) | 23:14:18 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script85.ps1](ws02/script85.ps1) | 23:16:04 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script86.ps1](ws02/script86.ps1) | 23:17:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script87.ps1](ws02/script87.ps1) | 23:18:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script88.ps1](ws02/script88.ps1) | 23:18:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script89.ps1](ws02/script89.ps1) | 23:20:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script90.ps1](ws02/script90.ps1) | 23:21:27 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script91.ps1](ws02/script91.ps1) | 23:22:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script92.ps1](ws02/script92.ps1) | 23:25:46 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws03 (16 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script31.ps1](ws03/script31.ps1) | 21:20:48 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ws03/script32.ps1) | 21:22:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ws03/script33.ps1) | 21:57:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ws03/script34.ps1) | 22:11:30 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script35.ps1](ws03/script35.ps1) | 22:26:24 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script36.ps1](ws03/script36.ps1) | 22:28:40 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script37.ps1](ws03/script37.ps1) | 22:30:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script38.ps1](ws03/script38.ps1) | 22:32:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script39.ps1](ws03/script39.ps1) | 22:32:57 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script40.ps1](ws03/script40.ps1) | 22:34:12 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script41.ps1](ws03/script41.ps1) | 22:35:45 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script42.ps1](ws03/script42.ps1) | 22:37:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script43.ps1](ws03/script43.ps1) | 22:43:03 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script44.ps1](ws03/script44.ps1) | 22:44:34 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script45.ps1](ws03/script45.ps1) | 23:08:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script46.ps1](ws03/script46.ps1) | 23:24:43 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws04 (17 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script31.ps1](ws04/script31.ps1) | 21:20:51 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ws04/script32.ps1) | 21:22:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ws04/script33.ps1) | 22:46:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ws04/script34.ps1) | 22:51:07 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script35.ps1](ws04/script35.ps1) | 22:51:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script36.ps1](ws04/script36.ps1) | 22:52:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script37.ps1](ws04/script37.ps1) | 23:13:59 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script38.ps1](ws04/script38.ps1) | 23:15:00 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script39.ps1](ws04/script39.ps1) | 23:16:32 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script40.ps1](ws04/script40.ps1) | 23:18:04 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script41.ps1](ws04/script41.ps1) | 23:19:22 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script42.ps1](ws04/script42.ps1) | 23:20:52 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script43.ps1](ws04/script43.ps1) | 23:21:40 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script44.ps1](ws04/script44.ps1) | 23:22:10 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script45.ps1](ws04/script45.ps1) | 23:22:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script46.ps1](ws04/script46.ps1) | 23:23:58 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script48.ps1](ws04/script48.ps1) | 23:25:44 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws05 (10 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script30.ps1](ws05/script30.ps1) | 21:04:01 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script31.ps1](ws05/script31.ps1) | 21:20:50 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ws05/script32.ps1) | 21:22:05 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ws05/script33.ps1) | 21:22:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ws05/script34.ps1) | 21:22:52 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script35.ps1](ws05/script35.ps1) | 21:23:06 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script36.ps1](ws05/script36.ps1) | 22:46:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script37.ps1](ws05/script37.ps1) | 22:51:10 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script38.ps1](ws05/script38.ps1) | 22:51:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script39.ps1](ws05/script39.ps1) | 22:52:24 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws06 (7 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script29.ps1](ws06/script29.ps1) | 21:20:39 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script30.ps1](ws06/script30.ps1) | 21:20:53 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script31.ps1](ws06/script31.ps1) | 21:21:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ws06/script32.ps1) | 22:46:37 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ws06/script33.ps1) | 22:51:09 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ws06/script34.ps1) | 22:51:56 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script35.ps1](ws06/script35.ps1) | 22:52:25 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## ws07 (9 scripts)

| Script | First run (UTC) | User | How it ran | Source |
|---|---|---|---|---|
| [script28.ps1](ws07/script28.ps1) | 21:04:20 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script29.ps1](ws07/script29.ps1) | 21:06:36 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script30.ps1](ws07/script30.ps1) | 21:10:08 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script31.ps1](ws07/script31.ps1) | 21:20:41 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script32.ps1](ws07/script32.ps1) | 21:21:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script33.ps1](ws07/script33.ps1) | 22:46:38 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script34.ps1](ws07/script34.ps1) | 22:51:09 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script35.ps1](ws07/script35.ps1) | 22:51:55 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |
| [script36.ps1](ws07/script36.ps1) | 22:52:26 | SYSTEM | Azure Run Command | PowerShell Operational 4104 in image |

## Files not kept

ARTEX also uploaded these web shells to web01. The logs keep their names and times but not their content. So they have no copy here.

| Host | Written (UTC) | File | Written by |
|---|---|---|---|
| web01 | 18:57:45 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\a.asPx | w3wp.exe |
| web01 | 19:35:59 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\x.ASHX | w3wp.exe |
| web01 | 19:36:00 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\x.ASPX | w3wp.exe |
| web01 | 19:36:15 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\y.ASHX | w3wp.exe |
| web01 | 19:36:21 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\y.ASHX | w3wp.exe |
| web01 | 19:36:25 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\r.ASHX | w3wp.exe |
| web01 | 19:38:50 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\g.ASHX | w3wp.exe |
| web01 | 19:39:28 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\s.ASHX | w3wp.exe |
| web01 | 19:40:26 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\e.ASHX | w3wp.exe |
| web01 | 19:43:46 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\s1.ASHX | w3wp.exe |
| web01 | 19:43:50 | C:\inetpub\mizanpay\uploads\kyc\CUS-100007\r2.ASHX | w3wp.exe |
| web01 | 19:44:09 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\sh.ASHX | w3wp.exe |
| web01 | 19:45:38 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\put.ASHX | w3wp.exe |
| web01 | 19:51:33 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\srv.ASHX | w3wp.exe |
| web01 | 19:53:26 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\srv2.ASHX | w3wp.exe |
| web01 | 20:16:28 | C:\inetpub\mizanpay\uploads\kyc\CUS-777777\f.ASHX | w3wp.exe |
