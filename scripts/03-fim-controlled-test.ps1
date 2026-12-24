# Authorized local lab only. Run one action at a time; wait for each SIEM alert.
# Does not touch other files or remove the test directory.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Create','Modify','Delete')]
    [string]$Action
)
$ErrorActionPreference = 'Stop'
$Root = 'C:\Wazuh-FIM-Test'
$Path = Join-Path $Root 'test-file.txt'
$Expected = 'Wazuh SIEM Lab - File modification detection test.'
if (-not (Test-Path -LiteralPath $Root -PathType Container)) {
    throw 'Create and configure the dedicated monitoring directory first.'
}
if ((Get-Item -LiteralPath $Root -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
    throw 'Refusing to operate on a redirected directory.'
}
if (Test-Path -LiteralPath $Path) {
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Refusing to operate on a directory or link.'
    }
}
switch ($Action) {
    'Create' {
        if (Test-Path -LiteralPath $Path) { throw 'Test file already exists.' }
        New-Item -Path $Path -ItemType File | Out-Null
        Get-Item -LiteralPath $Path | Select-Object Name,Length,LastWriteTime
    }
    'Modify' {
        if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { throw 'Create the test file first.' }
        if ((Get-Item -LiteralPath $Path).Length -ne 0) { throw 'Test file is not empty. Do not modify unknown content.' }
        Add-Content -LiteralPath $Path -Value $Expected
        Get-Item -LiteralPath $Path | Select-Object Name,Length,LastWriteTime
        Get-FileHash -LiteralPath $Path -Algorithm SHA256
    }
    'Delete' {
        if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { throw 'Test file is absent.' }
        if ((Get-Content -LiteralPath $Path -Raw).TrimEnd() -ne $Expected) { throw 'Unexpected test content; refusing deletion.' }
        Remove-Item -LiteralPath $Path
        Test-Path -LiteralPath $Path
        Test-Path -LiteralPath $Root
    }
}
