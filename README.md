# powershell


### 1.Add signature (Depends on org policy.):
```ps1
   Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
   .\signature\Add-Signature.ps1 .\TARGET.ps1
```