# Publishes single-file Vela.exe into dist\ and updates SHA256SUMS.txt
$ErrorActionPreference = "Stop"

dotnet publish "VelaHUD\VelaHUD.csproj" -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -o "dist" --nologo

if (Test-Path "dist\Vela.exe") {
    $hash = (Get-FileHash "dist\Vela.exe" -Algorithm SHA256).Hash
    $size = [math]::Round((Get-Item "dist\Vela.exe").Length / 1MB, 2)
    "$hash  Vela.exe" | Set-Content -Path "dist\SHA256SUMS.txt" -Encoding ASCII
    Write-Host "[OK] dist\Vela.exe ($size MB)" -ForegroundColor Green
    Write-Host "SHA256: $hash" -ForegroundColor Gray
}
