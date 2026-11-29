Import-Module utils -Force

Describe 'Log-And-PrintConsole' {

    Context 'Writing to a real file (using TestDrive)' {

        It 'creates the file and writes the content when the file does not exist' {
            $path = Join-Path $TestDrive 'new.log'

            Log-And-PrintConsole -LogPath $path -Value 'first line'

            $path | Should Exist
            Get-Content $path | Should Be 'first line'
        }

        It 'appends to an existing file without overwriting' {
            $path = Join-Path $TestDrive 'append.log'

            Log-And-PrintConsole -LogPath $path -Value 'line1'
            Log-And-PrintConsole -LogPath $path -Value 'line2'

            $lines = @(Get-Content $path)
            $lines.Count | Should Be 2
            $lines[0]    | Should Be 'line1'
            $lines[1]    | Should Be 'line2'
        }
    }

    Context 'Verifying calls by mocking Add-Content' {
        Mock Add-Content { } -ModuleName utils

        It 'calls Add-Content exactly once' {
            Log-And-PrintConsole -LogPath 'C:\dummy.log' -Value 'hello'

            Assert-MockCalled Add-Content -ModuleName utils -Times 1 -Exactly -Scope It
        }

        It 'passes Path and Value through to Add-Content' {
            Log-And-PrintConsole -LogPath 'C:\dummy.log' -Value 'hello'

            Assert-MockCalled Add-Content -ModuleName utils -Times 1 -Exactly -Scope It `
                -ParameterFilter { $Path -eq 'C:\dummy.log' -and $Value -eq 'hello' }
        }
    }

    Context 'When Add-Content fails' {
        Mock Add-Content { throw 'disk error' } -ModuleName utils

        It 'propagates the exception to the caller' {
            { Log-And-PrintConsole -LogPath 'C:\dummy.log' -Value 'x' } |
                Should Throw 'disk error'
        }
    }
}