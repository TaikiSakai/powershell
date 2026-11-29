# tests\Run-Tests.ps1
$root = Split-Path $PSScriptRoot -Parent
$env:PSModulePath = "$root\src\lib;$env:PSModulePath"
Invoke-Pester $PSScriptRoot