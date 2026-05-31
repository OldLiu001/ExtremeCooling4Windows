# ExtremeCooling4Windows

Windows version of ExtremeCooling4Linux - Control Lenovo Legion Extreme Cooling fan mode via PowerShell WMI.

## Requirements

- Lenovo Legion laptop with VPC (Virtual Power Controller) driver installed
- Windows 10/11
- Administrator privileges (UAC)

## Usage

```powershell
# Run as administrator
.\ec4win.ps1 status   # Check Extreme Cooling status
.\ec4win.ps1 enable   # Enable Extreme Cooling
.\ec4win.ps1 disable  # Disable Extreme Cooling
.\ec4win.ps1 info     # Show fan and thermal information
```

## How it works

Uses Lenovo's built-in WMI class `LENOVO_GAMEZONE_DATA` which is provided by the VPC driver:

- `SetFanCooling(Data)` - Enable/Disable fan cooling (1=on, 0=off)
- `GetFanCoolingStatus()` - Get current fan cooling status
- `GetFanCount()`, `GetFan1Speed()`, `GetFan2Speed()` - Fan information
- `GetIRTemp()`, `GetCPUTemp()`, `GetGPUTemp()` - Temperature readings

## Supported Models

Tested on: Lenovo Legion Y720 (80WK)

Should work on any Lenovo Legion laptop with:
- VPC driver installed
- `LENOVO_GAMEZONE_DATA` WMI class available

## License

GPLv3 - Same as original ExtremeCooling4Linux
