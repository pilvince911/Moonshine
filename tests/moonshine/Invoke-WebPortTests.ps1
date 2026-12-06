#Requires -Version 5.1
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '../../tools/moonshine-setup/Web-Port.ps1')
function Listeners([int]$base,[int]$id) {
    @(($base-5),$base,($base+1),($base+21)) | ForEach-Object { [pscustomobject]@{OwningProcess=$id;LocalPort=$_} }
}
foreach($base in @(47989,48989,52000)) {
    $rows=@(Listeners $base 42)+@(Listeners 50000 17)
    if ((Find-MoonshineWebPort $rows @(42)) -ne ($base+1)) {throw "Wrong web port for $base"}
    if ($null -ne (Find-MoonshineWebPort $rows @(42,17))) {throw 'Ambiguous hosts must not open a URL'}
    if ($null -ne (Find-MoonshineWebPort @($rows[0]) @(42))) {throw 'An incomplete listener set must not open a URL'}
    if ((Get-MoonshineConfiguredPort "port = $base # comment") -ne $base) {throw 'Custom port not respected'}
}
if ((Get-MoonshineConfiguredPort '# port = 48989') -ne 47989) {throw 'Bad default port'}
if ((Get-MoonshineConfiguredPort 'port = 99999999999') -ne 47989) {throw 'Malformed port not handled'}
Write-Output 'Moonshine port tests passed'
