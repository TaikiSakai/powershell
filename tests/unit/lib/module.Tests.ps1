Import-Module module -Force


Describe "Return Text" {
    It "Can OutPut text" {
        Get-Text | Should Be "This is a module's text."
    }
}