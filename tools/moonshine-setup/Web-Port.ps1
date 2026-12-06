#Requires -Version 5.1
function Find-MoonshineWebPort($Listeners,[int[]]$HostIds) {
    $candidates=@()
    foreach ($hostId in $HostIds) {
        $ports=@($Listeners | Where-Object { $_.OwningProcess -eq $hostId } | Select-Object -ExpandProperty LocalPort -Unique)
        foreach ($base in $ports) {
            if (($base - 5) -in $ports -and ($base + 1) -in $ports -and ($base + 21) -in $ports) { $candidates+=($base + 1) }
        }
    }
    if ($candidates.Count -eq 1) { return [int]$candidates[0] }
}
function Get-MoonshineWebUrl([switch]$Library) {
    $ids=@(Get-Process -Name sunshine,Moonshine -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Id)
    $port=Find-MoonshineWebPort @(Get-NetTCPConnection -State Listen -ErrorAction Stop) $ids
    if (-not $port) { throw 'Port Web introuvable. Verifie que Moonshine est demarre et que les autres hotes sont arretes.' }
    $path=if ($Library) {'/v2/library'} else {'/'}
    return ('https://localhost:{0}{1}' -f $port,$path)
}
function Get-MoonshineConfiguredPort([string]$ConfigText) {
    $ports=[regex]::Matches($ConfigText,'(?m)^[ \t]*port[ \t]*=[ \t]*([0-9]+)[ \t]*(?:#[^\r\n]*)?\r?$')
    if (-not $ports.Count) { return 47989 }
    $port=0
    if (-not [int]::TryParse($ports[$ports.Count-1].Groups[1].Value,[ref]$port) -or $port -lt 1019 -or $port -gt 65514) { return 47989 }
    return $port
}
