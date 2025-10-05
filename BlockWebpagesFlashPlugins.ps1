$RegPath = "HKLM:\SOFTWARE\Policies\Google\Chrome"
if (!(Test-Path $RegPath)) {
    New-Item -Path $RegPath -Force | Out-Null
}
New-ItemProperty -Path $RegPath -Name "DefaultPluginsSetting" -Value 3 -PropertyType DWord -Force
