param(
[string]$ServiceName = "SampleServiceApp"
)

Write-Host "=== Uninstalling service: $ServiceName ==="

# サービスが存在するか確認
$service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue
if (-not $service) {
    Write-Host "Service does not exist."
    exit
}

# 停止
if ($service.Status -ne "Stopped") {
    Write-Host "Stopping service..."
    Stop-Service -Name $ServiceName -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

# 削除
Write-Host "Deleting service..."
sc.exe delete $ServiceName | Out-Null

Write-Host "=== Service uninstalled successfully ==="
