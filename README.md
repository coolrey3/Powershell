# PowerShell Utility Scripts

A collection of PowerShell automation scripts for Windows system administration tasks.

## 📋 Overview

This repository contains PowerShell scripts designed for common IT administration tasks:

- **Application Installation**: Automated Notepad++ deployment
- **Registry Management**: System registry configuration automation

## 📦 Scripts

### Mercedes_Raymundo_ApplicationTool.ps1

Automated Notepad++ installation script with logging and architecture detection.

**Features:**
- Automatic OS architecture detection (32-bit/64-bit)
- Download and silent installation of Notepad++ 7.5.4
- Automatic log folder creation at `C:\Logs`
- Installation verification
- Full transcript logging

**Usage:**
```powershell
.\Mercedes_Raymundo_ApplicationTool.ps1
```

**Requirements:**
- Windows PowerShell 5.1+
- Administrator privileges
- Internet connection for downloading installer

**Log Location:** `C:\Logs\Notepad_Installation.log`

---

### Mercedes_Raymundo_RegistryTool.ps1

Registry key and value creation script with Event Viewer logging.

**Features:**
- Creates hierarchical registry structure under `HKLM:\Software`
- Automatic key existence verification
- Registry property creation with predefined values
- Event Viewer logging for audit trail
- Full transcript logging

**Registry Structure Created:**
```
HKLM:\Software\VB and VBA Program Settings\Power Analysis
    ├── Graph\
    │   ├── gColor(1,0) = 1
    │   ├── gColor(1,1) = 1
    │   ├── gColor(1,2) = 1
    │   ├── gColor(1,3) = 1
    │   ├── gColor(1,4) = 1
    │   ├── gColor(1,5) = 1
    │   └── gColorScheme = 1
    └── Recent\
        ├── 5
        ├── 6
        ├── 7
        ├── 8
        ├── 9
        └── 10
```

**Usage:**
```powershell
.\Mercedes_Raymundo_RegistryTool.ps1
```

**Requirements:**
- Windows PowerShell 5.1+
- Administrator privileges (required for HKLM registry writes)

**Event Log:** Application log, Source: "SamplePower Registry", Event ID: 1

## ⚙️ Requirements

- Windows PowerShell 5.1 or higher
- Administrator privileges for both scripts
- Windows 7 or later

## 🔒 Security Considerations

- Both scripts require administrator privileges
- Scripts modify system registry and install software
- Review scripts before execution in production environments
- Notepad++ installer is downloaded from official repository
- No credential storage or external API calls

## 🧪 Testing

Currently, no automated tests are implemented. Manual testing recommended:

1. Run in a test environment or VM first
2. Verify log output for errors
3. Check registry keys with `regedit` (RegistryTool)
4. Verify Notepad++ installation (ApplicationTool)

## 📝 License

This project is provided as-is for educational and administrative purposes.

## 🤝 Contributing

Improvements welcome! Please follow these guidelines:

1. Create a feature branch
2. Test changes in a VM or test environment
3. Update documentation
4. Submit a pull request

## 📚 Additional Resources

- [PowerShell Documentation](https://docs.microsoft.com/powershell/)
- [Notepad++ Official Site](https://notepad-plus-plus.org/)
- [Windows Registry Reference](https://docs.microsoft.com/windows/win32/sysinfo/registry)

---

**⚠️ Warning:** These scripts make system-level changes. Always test in a non-production environment first.
