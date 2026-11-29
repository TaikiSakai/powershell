# powershell


### 1.Add signature (Depends on org policy.):
```ps1
   Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
   .\signature\Add-Signature.ps1 .\TARGET.ps1
# powershell
```

### 2.Run tests:
Tests are written with [Pester](https://pester.dev/) (developed against Pester 3.4.0).

```ps1
   .\tests\Run-Tests.ps1
```

It can be run from any directory. `Run-Tests.ps1` adds `src\lib` to `$env:PSModulePath` for the current session only, so test files can import modules by name.

#### Layout
```
src\
  main.ps1
  lib\
    module\            # folder name must match the .psm1 name
      module.psm1      # entry point (dot-sources the implementation)
      sample-module.ps1
tests\
  Run-Tests.ps1
  unit\
    main.Tests.ps1
    lib\
      module.Tests.ps1
```

#### Writing a test
```ps1
   Import-Module module -Force

   Describe 'Write-OutputTest' {
       It 'returns a value' {
           Write-OutputTest | Should Be 'test'
       }
   }
```

#### Notes
- A module is resolved by name only if it is in `<name>\<name>.psm1` under a `PSModulePath` directory.
- `-Force` reloads an already imported module. It is needed when editing a module and re-running tests in the same session.
- Pester 3.x uses `Should Be` (no dash). Pester 5 uses `Should -Be`, and requires `Import-Module` to be inside `BeforeAll { }`.
- Running a test file on its own (e.g. from an editor) fails to find modules, because `PSModulePath` is only set by `Run-Tests.ps1`.``