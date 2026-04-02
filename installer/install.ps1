param(
[string]$ServiceName = "SampleServiceApp",
[string]$DisplayName = "Sample Service Application",
[string]$ExePath = "C:\dev-works\SampleServiceApp\bin\Debug\SampleServiceApp.exe"
)

Write-Host "=== Installing service: $ServiceName ==="

# サービスが存在するか確認
$existing = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue

if ($existing) {
Write-Host "Service already exists. Removing..."

if ($existing.Status -ne "Stopped") {
    Write-Host "Stopping service..."
    Stop-Service -Name $ServiceName -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

sc.exe delete $ServiceName | Out-Null
Start-Sleep -Seconds 2

}

# サービス作成
Write-Host "Creating service..."

New-Service -Name $ServiceName -BinaryPathName $ExePath -DisplayName $DisplayName -StartupType Automatic

# サービス開始
#一旦コメント
# Write-Host "Starting service..."
# Start-Service -Name $ServiceName

Write-Host "=== Service installed successfully ==="
