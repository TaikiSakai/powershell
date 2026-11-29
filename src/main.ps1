# Import-Module "$PSScriptRoot\lib\module"
Import-Module "$PSScriptRoot\lib\module" -Force

function Remove-OldFiles {
    param (
        [Parameter(Mandatory = $true)]
        [string]$TargetPath
    )

    try {
        if (-not (Test-Path -Path $TargetPath)) {
            throw "Could not finf target path. $TargetPath"
        }
        Remove-Item -Path "$TargetPath\*.tmp" -Force -ErrorAction Stop
        Write-Host "Deleted temp file." -ForegroundColor Green
        return 0
    }
    catch {
        Write-Error "An error occurred. $($_.Exception.Message)"
        return 1
    }

        Write-Host "Proccess completed"
}

# $exitCode = Remove-OldFiles -TargetPath "C:\Temp"
Write-Host "Proccess completed"

Write-OutputTest

# SIG # Begin signature block
# MIII6gYJKoZIhvcNAQcCoIII2zCCCNcCAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUyUMqO65yClEHK+RwgvY3lf1n
# FLWgggVcMIIFWDCCA0CgAwIBAgIQMOgeErSO84JDhEyBcPQ5ujANBgkqhkiG9w0B
# AQsFADBDMRswGQYDVQQLDBJTZWxmLXNpZ25lZCBSb290Q0ExJDAiBgNVBAMMG1Bv
# d2VyU2hlbGwgU2NyaXB0IGJ5IG15c2VsZjAgFw0yNjExMjkwNDU5NDdaGA8yMDk4
# MTIzMTE1MDAwMFowQzEbMBkGA1UECwwSU2VsZi1zaWduZWQgUm9vdENBMSQwIgYD
# VQQDDBtQb3dlclNoZWxsIFNjcmlwdCBieSBteXNlbGYwggIiMA0GCSqGSIb3DQEB
# AQUAA4ICDwAwggIKAoICAQCucOxuOdSA57xkd8wwxXlgQq9Uj/IOGBfe16ZImStt
# meEtINNxOcu5Yc1V+ajylqOqSBJ3KOU1XqrQcnqmwylG2NmAAa1aSlLpbwwLz/zs
# 7gzMkdvrGepZiw7kXnTPKPZBbP6dqGDnSzDq3bL6CQxR5eyjxTszllXlittse1OO
# OiTjYQ4YFQu72Vr8DzzoSaZX/NHVRMzN0ndgM/KTESJWhTOgi17Ys0ciz9IWU75l
# gUo4FvZNvHN7ZckMmMwk2Xbxo3q77y09TulDivhPZim43gpb2U0ISkk1ELle1ot/
# z82U2smSqaPf7GMU5cjqRnUE5vYhkMbtS+Uq4EgDl7BcPUA7NOHj8vcZNoiVQmk5
# Y9wPVvrbaOYDvcUFyisiB2zPXuzITAaxrXCwN43SejXvUZijBa0k24QEkevA6Fma
# 0BnpS/HTYB/sNEKtxlFYj4UNCevQsZohGYhF8YL4H0XRqF/gokL/7lcrq1G43cnE
# DloQCvFnhWzIqGfBPZ0VIYoAG7BkC3DrE4w2BE8yoshbG1HEujVKq1AlviBKUYR9
# Qi0ILJzCQdjZRwNf1uqZYpDTL8fjRDUV0SK5S7TMFjebQLO41uyLIiQ5bj4YW0E/
# PFb1D/S8WzLzjuFGKy5Jcj1zf5g/5TQMWc3qYFdFZtO3gk5dx3u10HYhNOj+h4Aa
# nQIDAQABo0YwRDAOBgNVHQ8BAf8EBAMCB4AwEwYDVR0lBAwwCgYIKwYBBQUHAwMw
# HQYDVR0OBBYEFIeAnxuKEpzaQx9Dt/jTBuW0xz5yMA0GCSqGSIb3DQEBCwUAA4IC
# AQCT1ztYxFpVAVmJT5wi74xYntNoKGEhuvk462VWY1os5mB76Xo3vj1IdPuuBb/q
# Dz8q+Gnhqp9+eyDlyQnYD8YEg0FKp8kMlgEnS6t533EzZM2fFBLBIppfACKX2om7
# MzxlqOcgF8u/mUIA4nt2SgJ8c46mbTn0sYYU0+hDusjfA+lgPt1bXcx3kHJjUSP/
# rSp6IZH0VPumEMHuvwqf8pDYFtVAB6gq+G2ho0xv1PEAlc60ZjNAhrdP/8sDiCf8
# J/vDqlRCdVQC+zdej9J3Ln1Js8Yoav5TMXuIcSU/E/B5Lu7ITTibbSGJCKpimRVB
# 25XKKf5AKDxU1zbJSyHxscH1V238wl+jkpURpCunQJim0dcFYWFOg36mlDOka6Lr
# CMz/ejpMsGYI2pruLYUbJVpcCHOGWw/Qnl7lTdGLttppSJPqv0i8COu47XgHau+l
# sUSbmoyoSfRNxGrl7DqmDhrFzCjIv15HTn2+r9fgmUc2Ui6Q6SzdWQ25GPGw5plW
# mrLC45fDHY+LtihxYguwe++LNco1tescqN7dzc06Djcj4qM0TW5HZhjmpd6rSrgU
# SPRB5ESrgx4jMVUdkyNaEg0e+37Jb3OhQ1Uj4iD5AgN4tZUfYYwAz0EtWUO/eByC
# AckOJx8F2EBwxGun/HVA5uQai73/6S/7mw59Ed0puzHMajGCAvgwggL0AgEBMFcw
# QzEbMBkGA1UECwwSU2VsZi1zaWduZWQgUm9vdENBMSQwIgYDVQQDDBtQb3dlclNo
# ZWxsIFNjcmlwdCBieSBteXNlbGYCEDDoHhK0jvOCQ4RMgXD0ObowCQYFKw4DAhoF
# AKB4MBgGCisGAQQBgjcCAQwxCjAIoAKAAKECgAAwGQYJKoZIhvcNAQkDMQwGCisG
# AQQBgjcCAQQwHAYKKwYBBAGCNwIBCzEOMAwGCisGAQQBgjcCARUwIwYJKoZIhvcN
# AQkEMRYEFHnlrro3fD5uj7G3QAYFAVHPlewXMA0GCSqGSIb3DQEBAQUABIICAEEh
# sDaQ6n0lEHYlObKJB51JQOtAowp8E0ig7ph6357dBJhG4pqwMgU/bb8AissuT3DQ
# MkBbgbN3zfwVGcVVXf/kql84hDrhcVDUo6bEdWcd3mdnQehpncvVO3X/xeEF1h0Q
# 0ViJ2zmGU9Tybup2CSNofezJh4NkPR1um51Kbb6YguK/6t6TVXoUcbASj3GzhE3T
# xvWcN8ZB8MpkXUXAwyMS6vZg7rwBNK0+4WHB2neAS3oBAeBRn9qI271gBoqPxmRX
# w5qmzlLIsTTT27DP9+BsNzgj2vcXH9F0OkjPWBY75KoihLRgP/0d7XkUPC9GFEsZ
# S62jTOxuDhsUax72kQBAAkeXSc9xoO1RFBCs6wK9VIDMtA6/B1l4ZgHPbIIzKJW/
# /cXuPi4BeHMpKcP6W9ZdbQLhUa780KaLPSKQBKKdXAKCNZcRP1pO7qCyBTStzNXz
# DznI2pm9+efS5xhJaG5nVEkj6dRoFVZFzOonF5sv1Ag1KQwSjF0W0mp0EsqeUE3S
# joXN7S/s9YjlF1mXJNHCznKF35U9mJwAotB2RcMStXnl+H5+kdE5UvqdY3/GsQzq
# 13IMNw+7RS12TuPDjet4HDa+KJVWORsI0xVgOeear70PS3Zt/h4zv7fPAaT31/er
# 44i9VT5gABlOW5Z2Ns5VTq/kRJnoe0R8d3bP+2FJ
# SIG # End signature block
