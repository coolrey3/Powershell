# PowerShell Scripts

[![PowerShell CI/CD](https://github.com/coolrey3/Powershell/actions/workflows/ci.yml/badge.svg)](https://github.com/coolrey3/Powershell/actions/workflows/ci.yml)

A collection of PowerShell automation scripts for application installation and registry management.

## 📋 Scripts

### Mercedes_Raymundo_ApplicationTool.ps1
Automated Notepad++ installation script that:
- Detects system architecture (32-bit or 64-bit)
- Creates log folder at `C:\Logs`
- Downloads and silently installs appropriate Notepad++ version
- Logs the entire process to `C:\Logs\Notepad_Installation.log`

**Features:**
- Architecture detection (32-bit/64-bit)
- Automated download from official Notepad++ repository
- Silent installation
- Comprehensive logging
- Idempotent (checks if already installed)

**Usage:**
```powershell
# Run as Administrator
.\Mercedes_Raymundo_ApplicationTool.ps1
```

### Mercedes_Raymundo_RegistryTool.ps1
Registry configuration tool that:
- Creates custom registry keys under `HKLM:\Software`
- Manages "VB and VBA Program Settings" and "Power Analysis" keys
- Creates and populates Graph and Recent subkeys with properties
- Logs all operations to Windows Event Log
- Validates successful creation

**Features:**
- Dynamic registry key creation
- Property configuration
- Validation and verification
- Event log integration
- Error handling

**Usage:**
```powershell
# Run as Administrator
.\Mercedes_Raymundo_RegistryTool.ps1
```

## 🧪 Testing

This project uses [Pester](https://pester.dev/) for testing.

### Install Pester
```powershell
Install-Module -Name Pester -Force -SkipPublisherCheck
```

### Run Tests
```powershell
# Run all tests
Invoke-Pester -Path ./Tests

# Run with detailed output
Invoke-Pester -Path ./Tests -Output Detailed

# Run specific test file
Invoke-Pester -Path ./Tests/ApplicationTool.Tests.ps1
```

## 🔍 Code Quality

### PSScriptAnalyzer (Linting)

Install PSScriptAnalyzer:
```powershell
Install-Module -Name PSScriptAnalyzer -Force
```

Run static analysis:
```powershell
# Analyze all scripts
Invoke-ScriptAnalyzer -Path . -Recurse -Settings PSScriptAnalyzerSettings.psd1

# Analyze specific script
Invoke-ScriptAnalyzer -Path .\Mercedes_Raymundo_ApplicationTool.ps1
```

## 🔄 CI/CD

GitHub Actions workflow automatically:
- ✅ Runs Pester tests on all pull requests
- ✅ Performs PSScriptAnalyzer linting
- ✅ Runs on Windows environment
- ✅ Uploads test results as artifacts

See `.github/workflows/ci.yml` for workflow configuration.

## ⚙️ Requirements

- Windows PowerShell 5.1+ or PowerShell Core 7+
- Administrator privileges (for registry and application installation)
- Internet connection (for application downloads)

## 📝 Configuration

### PSScriptAnalyzer Settings
Customize linting rules in `PSScriptAnalyzerSettings.psd1`:
- Severity levels (Error, Warning)
- Excluded rules
- Included rules for best practices

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Quick start:
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/improvement`)
3. Make your changes
4. Run tests and linting locally
5. Commit with clear messages (`git commit -am 'Add improvement'`)
6. Push to your fork (`git push origin feature/improvement`)
7. Create a Pull Request

## 🔒 Security Notes

- ⚠️ Always review scripts before running with administrator privileges
- ⚠️ Be cautious with registry modifications
- ✅ Test in a non-production environment first
- ✅ Keep logs for audit trails
- ✅ Use `-WhatIf` parameter when available for dry runs

## 📄 License

This project is provided as-is for educational and automation purposes.

## 📚 Resources

- [PowerShell Documentation](https://docs.microsoft.com/en-us/powershell/)
- [Pester Testing Framework](https://pester.dev/)
- [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer)
- [PowerShell Best Practices](https://docs.microsoft.com/en-us/powershell/scripting/developer/cmdlet/cmdlet-development-guidelines)
