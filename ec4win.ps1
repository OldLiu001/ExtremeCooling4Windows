#Requires -RunAsAdministrator

$Action = $args[0]

try {
    $gz = Get-CimInstance -Namespace root\wmi -ClassName LENOVO_GAMEZONE_DATA -ErrorAction Stop
} catch {
    Write-Host "Error: LENOVO_GAMEZONE_DATA not found. Lenovo VPC driver required." -ForegroundColor Red
    exit 1
}

switch ($Action) {
    'status' {
        $result = Invoke-CimMethod -InputObject $gz -MethodName GetFanCoolingStatus
        $status = if ($result.Data -eq 1) { 'Enabled' } else { 'Disabled' }
        Write-Host "Extreme Cooling: $status"
    }
    'enable' {
        Invoke-CimMethod -InputObject $gz -MethodName SetFanCooling -Arguments @{Data = 1} | Out-Null
        Write-Host 'Extreme Cooling Enabled'
    }
    'disable' {
        Invoke-CimMethod -InputObject $gz -MethodName SetFanCooling -Arguments @{Data = 0} | Out-Null
        Write-Host 'Extreme Cooling Disabled'
    }
    'info' {
        Write-Host "Fan Count: $((Invoke-CimMethod -InputObject $gz -MethodName GetFanCount).Data)"
        Write-Host "Fan1 Speed: $((Invoke-CimMethod -InputObject $gz -MethodName GetFan1Speed).Data) RPM"
        Write-Host "Fan2 Speed: $((Invoke-CimMethod -InputObject $gz -MethodName GetFan2Speed).Data) RPM"
        Write-Host "Fan Max Speed: $((Invoke-CimMethod -InputObject $gz -MethodName GetFanMaxSpeed).Data) RPM"
        Write-Host "IR Temp: $((Invoke-CimMethod -InputObject $gz -MethodName GetIRTemp).Data) C"
        Write-Host "Thermal Table ID: $((Invoke-CimMethod -InputObject $gz -MethodName GetThermalTableID).Data)"
    }
    default {
        Write-Host @"
Usage:
  status   - Check Extreme Cooling status
  enable   - Enable Extreme Cooling
  disable  - Disable Extreme Cooling
  info     - Show fan and thermal information
"@ 
    }
}
