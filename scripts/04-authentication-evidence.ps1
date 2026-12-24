# Read-only event investigation for the dedicated synthetic account.
# Windows PowerShell as Administrator; select an appropriate window.
param([datetime]$StartTime = (Get-Date).AddDays(-1))
auditpol /get /subcategory:"Logon"
$Events = Get-WinEvent -FilterHashtable @{
    LogName='Security'; Id=4625; StartTime=$StartTime
} -ErrorAction SilentlyContinue
$Events | Where-Object {
    $xml = [xml]$_.ToXml()
    ($xml.Event.EventData.Data | Where-Object {
        $_.Name -eq 'TargetUserName' -and $_.'#text' -eq 'WazuhLabTest'
    })
} | Select-Object TimeCreated, Id, LevelDisplayName | Format-Table -AutoSize
[bool](Get-LocalUser -Name 'WazuhLabTest' -ErrorAction SilentlyContinue)
