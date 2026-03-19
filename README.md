# PowerShell Scripts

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

## 🚀 Usage

### Application Tool
```powershell
# Run as Administrator
.\Mercedes_Raymundo_ApplicationTool.ps1
```

### Registry Tool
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
- Runs Pester tests on all pull requests
- Performs PSScriptAnalyzer linting
- Runs on Windows environment
- Uploads test results as artifacts

See `.github/workflows/ci.yml` for workflow configuration.

## ⚙️ Requirements

- Windows PowerShell 5.1+ or PowerShell Core 7+
- Administrator privileges (for registry and application installation)
- Internet connection (for application downloads)

## 📝 Configuration

### PSScriptAnalyzer Settings
Customize linting rules in `PSScriptAnalyzerSettings.psd1`:
- Severity levels
- Excluded rules
- Custom rule parameters

## 🤝 Contributing

1. Create a feature branch (`git checkout -b feature/improvement`)
2. Make your changes
3. Run tests and linting locally
4. Commit your changes (`git commit -am 'Add improvement'`)
5. Push to the branch (`git push origin feature/improvement`)
6. Create a Pull Request

## 📄 License

This project is provided as-is for educational and automation purposes.

## 🔒 Security Notes

- Always review scripts before running with administrator privileges
- Be cautious with registry modifications
- Test in a non-production environment first
- Keep logs for audit trails
