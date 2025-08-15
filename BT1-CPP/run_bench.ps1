# ==== Cấu hình ====
$csvPath = "result_fib.csv"
$maxN = 10000
$maxRecN = 50

# ==== Hàm tiện ích: chạy exe với N và trích thời gian ====
function Get-TimeFromExe {
    param(
        [string]$exePath,
        [int]$N
    )
    # Gửi N vào stdin
    $output = $N | & $exePath 2>$null

    # Regex tìm giá trị thời gian (dạng 1.23e-06)
    $pattern = 'Thoi gian.*?:\s*([0-9eE\+\-\.]+)\s*s'
    foreach ($line in $output) {
        if ($line -match $pattern) {
            return $matches[1]
        }
    }
    return ""   # không tìm thấy
}

# ==== Tạo danh sách N với quy tắc bước nhảy ====
$rand = New-Object System.Random
$Ns = New-Object System.Collections.Generic.List[int]
$n = 1
while ($n -le $maxN) {
    $Ns.Add($n)
    if ($n -le 10) {
        $n += 1                      # bước cố định 1
    } else {
        $n += $rand.Next(1, 11)       # bước random 1..10
    }
}

# ==== Ghi header CSV ====
"N,rec(s),loop(s),dp(s)" | Out-File -Encoding UTF8 $csvPath

# ==== Chạy và lưu kết quả ====
foreach ($N in $Ns) {
    $rec = ""
    if ($N -le $maxRecN) {
        $rec = Get-TimeFromExe -exePath "./fib_rec.exe" -N $N
    }

    $loop = Get-TimeFromExe -exePath "./fib_loop.exe" -N $N
    $dp   = Get-TimeFromExe -exePath "./fib_dp.exe"   -N $N

    "$N,$rec,$loop,$dp" | Add-Content -Encoding UTF8 $csvPath
    Write-Host "Done N=$N  rec=$rec  loop=$loop  dp=$dp"
}

Write-Host "Hoan thanh! Ket qua luu tai: $csvPath"
