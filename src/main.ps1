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

# SIG # Begin signature block
# MIII6gYJKoZIhvcNAQcCoIII2zCCCNcCAQExCzAJBgUrDgMCGgUAMGkGCisGAQQB
# gjcCAQSgWzBZMDQGCisGAQQBgjcCAR4wJgIDAQAABBAfzDtgWUsITrck0sYpfvNR
# AgEAAgEAAgEAAgEAAgEAMCEwCQYFKw4DAhoFAAQUQBQf0/jJp2selJFkuhb5JNSB
# ze6gggVcMIIFWDCCA0CgAwIBAgIQMOgeErSO84JDhEyBcPQ5ujANBgkqhkiG9w0B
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
# AQkEMRYEFI2BGoPqBMoskujU6zpEWgKt5cS2MA0GCSqGSIb3DQEBAQUABIICAEUe
# rIBhx7sP/Qtu9hJ0uyJfZxfRw7ODTovcCHPeDenV9Ydy/2TK7txIDfgSe4CC2yMe
# leTyYje9cJ5bvOv52ZQii1x5ixSBXtfsWizur+tOb0eV6TWbiXpnTgC06XZmmJJu
# G6kErq1ygPjgyRyEcC4a16pcgnP1W0JDbv5fAdwDJJERgSMj+WgIdqKZ2SIFw6vn
# snrn+UE1lqy7Uk8Pi6ttKImn+okz7RD/ilqMdnLAVuDqon0OH198psZwp4fCfKhz
# P4K3VSqXeMyhdbXSsgeziRI6BapD4hAzVk36GWqRwF6mNYDZ4Tqts0dLH1Xj6I4D
# zgp3C/+cbIIazrQaQq8f+039a+zeXSEEHKwk45b4NO5Ln/3wj6p9/ctCz8Fv9MWT
# WB9pFllmfu9XnKxLMc70fvrg/+6+FEXLAMOqEPG2T4fld1KFXj7SzBw1gj4XdJ2/
# oDYfnrwG1syYuDYy+1OZL/1YDPS4AsdCIPvUV9p8wXZ9ZcpM1sdcTt384GrON/01
# yBYnEvUXlVVSyK3kfSDIO3fWzdq///ax/DMzV0pZ7KjcVpsjTG0qjvqkA0DjINwA
# f3c2JEGvO5TH3vpZkhliqRkv+vPX2iN4bhD7rVLisIOPVTtFqHCF1n9aXlRNZhPo
# ZO0p30sZFA/I6N9n10vSqZG+LSqLlEVNuLsnmY/M
# SIG # End signature block
