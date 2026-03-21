# Contributing to PowerShell Scripts

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## 📋 Code of Conduct

- Be respectful and constructive
- Focus on what is best for the project
- Show empathy towards other contributors

## 🚀 Getting Started

### Prerequisites

- Windows PowerShell 5.1+ or PowerShell Core 7+
- Git for version control
- Pester for testing: `Install-Module -Name Pester -Force -SkipPublisherCheck`
- PSScriptAnalyzer for linting: `Install-Module -Name PSScriptAnalyzer -Force`

### Setup

1. **Fork the repository**
   ```bash
   # Click "Fork" on GitHub, then clone your fork
   git clone https://github.com/YOUR_USERNAME/Powershell.git
   cd Powershell
   ```

2. **Create a branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Write clear, maintainable code
   - Follow PowerShell best practices
   - Add/update tests as needed

4. **Test your changes**
   ```powershell
   # Run all tests
   Invoke-Pester -Path ./Tests -Output Detailed
   
   # Run linting
   Invoke-ScriptAnalyzer -Path . -Recurse -Settings PSScriptAnalyzerSettings.psd1
   ```

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: Add feature description"
   ```

6. **Push and create PR**
   ```bash
   git push origin feature/your-feature-name
   # Then create a Pull Request on GitHub
   ```

## 📝 Coding Standards

### PowerShell Style Guide

- **Use approved verbs**: `Get-`, `Set-`, `New-`, `Remove-`, etc.
- **PascalCase for functions**: `Get-SystemInfo`, `Install-Application`
- **camelCase for variables**: `$userName`, `$installPath`
- **Use full cmdlet names**: Avoid aliases in scripts (e.g., `Where-Object` not `?`)
- **Comment your code**: Explain complex logic
- **Error handling**: Use `try-catch` blocks for operations that may fail

### Example

```powershell
function Get-SystemArchitecture {
    <#
    .SYNOPSIS
        Detects the system architecture.
    
    .DESCRIPTION
        Returns whether the system is 32-bit or 64-bit.
    
    .EXAMPLE
        Get-SystemArchitecture
        Returns: "64-bit"
    #>
    
    try {
        if ([Environment]::Is64BitOperatingSystem) {
            return "64-bit"
        } else {
            return "32-bit"
        }
    }
    catch {
        Write-Error "Failed to detect architecture: $_"
        throw
    }
}
```

## 🧪 Testing Requirements

- **All new functions must have tests**
- **Existing tests must pass**
- **Aim for meaningful coverage** (not just lines, but logic paths)

### Test Structure

```powershell
Describe 'FunctionName' {
    Context 'When condition X' {
        It 'Should do Y' {
            # Arrange
            $input = "test"
            
            # Act
            $result = FunctionName -Input $input
            
            # Assert
            $result | Should -Be "expected"
        }
    }
}
```

## 🔍 Code Review Process

1. **Automated checks must pass**
   - PSScriptAnalyzer linting
   - Pester tests
   - GitHub Actions CI/CD

2. **Manual review**
   - Code quality and maintainability
   - Security considerations
   - Documentation completeness

3. **Feedback and iteration**
   - Address reviewer comments
   - Update PR as needed
   - Maintain a constructive dialogue

## 📦 Commit Message Guidelines

Use conventional commits format:

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `test:` Adding or updating tests
- `refactor:` Code refactoring
- `chore:` Maintenance tasks

**Examples:**
```
feat: Add support for custom installation paths
fix: Resolve registry key creation error on Windows 11
docs: Update README with new usage examples
test: Add tests for architecture detection
```

## 🐛 Reporting Bugs

When reporting bugs, please include:

- **PowerShell version**: `$PSVersionTable.PSVersion`
- **OS version**: `Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion`
- **Steps to reproduce**
- **Expected behavior**
- **Actual behavior**
- **Error messages or logs**

## 💡 Suggesting Features

Feature requests are welcome! Please:

- Check if the feature already exists or is planned
- Provide a clear use case
- Describe the expected behavior
- Consider backward compatibility

## 🔒 Security

- **Never commit credentials or secrets**
- **Avoid hardcoded paths when possible**
- **Validate user input**
- **Use secure methods for sensitive operations**

If you discover a security vulnerability, please email the maintainers privately instead of opening a public issue.

## 📚 Resources

- [PowerShell Best Practices](https://docs.microsoft.com/en-us/powershell/scripting/developer/cmdlet/cmdlet-development-guidelines)
- [Pester Documentation](https://pester.dev/docs/quick-start)
- [PSScriptAnalyzer Rules](https://github.com/PowerShell/PSScriptAnalyzer/tree/master/RuleDocumentation)

## ❓ Questions?

If you have questions, feel free to:
- Open an issue for discussion
- Comment on relevant PRs
- Reach out to maintainers

Thank you for contributing! 🎉
