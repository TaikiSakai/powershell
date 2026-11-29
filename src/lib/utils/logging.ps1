function Log-And-PrintConsole {
    param (
        [string] $LogPath,
        [string] $Value
    )

    Add-Content -Path $logPath -Value $value
    Write-Host $Value
}