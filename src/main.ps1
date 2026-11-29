. "$PSScriptRoot\lib\module.ps1"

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

Module-Output

# SIG # Begin signature block
# MIII6gYJKoZIhvcNAQcCoIII2zCCCNcCAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUcmqjuVz5dV/IpEi0Nahze18O
# AcKgggVcMIIFWDCCA0CgAwIBAgIQMOgeErSO84JDhEyBcPQ5ujANBgkqhkiG9w0B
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
# AQkEMRYEFOkUsmgBoIM6J92AK6d9PdxRYFnhMA0GCSqGSIb3DQEBAQUABIICAJgF
# +u+iy0LF2Pmhcef8X4f2Rh3seJka20oY4022lZmYoKd3CGL5HrT3Z+WOhjBObl4j
# ITkX1Mx9YXJjk1R7hp9saqp2OaNbX7LKhKTo+vWZxmwsaRakvmas+frCG9wN1qhj
# JjX1C+BE95hZZpwvOEG7XXL6FI0Nv+PM2F4aBWnXTKt5cO1U7u6f3YuRgOt9ZSCr
# fzyq7iEMFtBKwjGcwqmswkT4g7sCDTUVYptmUGGshEQ37Hv+41CDAGsqKbxNQhwK
# CS2n/HpCKOBQ3Mx31CYgJT2RvE3j0Clk414c11f2U2NPDby0XfuN0V3/RpKTgQZU
# by7E9XeZ6GjDJQ1+ZKejx8vb7ASgVhj9wdDOj5ZBlmD/LkPNANALkDn8IaCpNaYg
# LGz4U4JgVgVHHgaB9pqokBbBzzAiqffuNDcunRUKDIiE8WyfAeBZ6b9VdSW2ljzw
# O51Sjh+G2IjYx8uoL6ytHtbUuLtsrSHeVt00PSjzQpr5v9LJ4PxOnVnVvHIz5L63
# 0C0wlO1xmbcN/LrTqSQj+5FlZP1UdZ1qN4dLitBxFvh+mSd/MwFZfLnaiq4/X610
# qReRelj6XlknXS41+dNJBWD1EM67OmIybt5bSPjKaPJ6bQ7Ch5UOLjh3V3XwX0wK
# 26kcN5wXp3YKlJricpVoYvYHEi4fF4lHMF3FRzo2
# SIG # End signature block
