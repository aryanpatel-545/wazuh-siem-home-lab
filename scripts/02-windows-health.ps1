# Read-only; execute from Windows PowerShell with administrator privileges.
param(
    [Parameter(Mandatory = $true)]
    [string]$ManagerAddress
)
Get-Service -Name WazuhSvc
1514,1515 | ForEach-Object {
    Test-NetConnection -ComputerName $ManagerAddress -Port $_
}
Test-Path 'C:\Wazuh-FIM-Test'
Test-Path 'C:\Program Files (x86)\ossec-agent\ossec.conf.phase4-backup'
auditpol /get /subcategory:"Logon"
[bool](Get-LocalUser -Name 'WazuhLabTest' -ErrorAction SilentlyContinue)
