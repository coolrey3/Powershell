# Contributing to PowerShell Utility Scripts

Thank you for considering contributing to this project! Here are some guidelines to help you get started.

## 🔧 Development Setup

1. **Fork the repository** and clone your fork
2. **Install PSScriptAnalyzer** for local linting:
   ```powershell
   Install-Module -Name PSScriptAnalyzer -Force -Scope CurrentUser
   ```
3. Create a feature branch: `git checkout -b feature/your-feature-name`

## 📝 Code Standards

### PowerShell Style Guide

- Use **4 spaces** for indentation (not tabs)
- Follow **PascalCase** for function names
- Use **meaningful variable names** (no single letters except in loops)
- Add **comment-based help** for all functions
- Use **approved verbs** for function names (Get-, Set-, New-, etc.)

### Example Function Template:

```powershell
<#
.SYNOPSIS
    Brief description of what the function does.

.DESCRIPTION
    Detailed description of the function.

.PARAMETER ParameterName
    Description of the parameter.

.EXAMPLE
    Example-Function -ParameterName "value"
    
    Description of what this example does.

.NOTES
    Additional information about the function.
#>
function Example-Function {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$ParameterName
    )
    
    # Function logic here
}
```

## ✅ Testing Your Changes

### Local Linting

Before submitting, run PSScriptAnalyzer locally:

```powershell
# Analyze a single script
Invoke-ScriptAnalyzer -Path .\YourScript.ps1 -Settings .\PSScriptAnalyzerSettings.psd1

# Analyze all scripts
Get-ChildItem -Path . -Filter *.ps1 -Recurse | ForEach-Object {
    Invoke-ScriptAnalyzer -Path $_.FullName -Settings .\PSScriptAnalyzerSettings.psd1
}
```

### Manual Testing

- **Test in a VM or sandbox environment** before production
- **Run with different user privilege levels** if applicable
- **Verify error handling** by intentionally causing failures
- **Check log output** for completeness and accuracy

## 🔒 Security Guidelines

- **Never commit credentials** or API keys
- **Sanitize file paths** to prevent injection
- **Validate all user inputs**
- **Use Write-Verbose for debug output**, not Write-Host
- **Document required privileges** (e.g., Administrator)

## 📤 Submitting Changes

1. **Ensure all tests pass** (CI will run automatically on PR)
2. **Update documentation** if you're adding new features
3. **Write clear commit messages**:
   - Use present tense ("Add feature" not "Added feature")
   - Capitalize the first letter
   - Keep first line under 50 characters
   - Add detailed description after blank line if needed

   ```
   Add automated backup functionality
   
   - Implements scheduled backup jobs
   - Adds compression option
   - Includes email notifications on failure
   ```

4. **Create a Pull Request** with:
   - Clear title describing the change
   - Description of what changed and why
   - Any breaking changes highlighted
   - Screenshots/logs if applicable

## 🐛 Reporting Bugs

When reporting bugs, include:

- **PowerShell version**: `$PSVersionTable`
- **Operating System**: Windows version
- **Steps to reproduce** the issue
- **Expected vs actual behavior**
- **Error messages** (full stack trace if available)
- **Relevant logs**

## 💡 Feature Requests

Feature requests are welcome! Please include:

- **Use case**: What problem does this solve?
- **Proposed solution**: How should it work?
- **Alternatives considered**: Other approaches you thought about
- **Additional context**: Screenshots, examples, etc.

## 📜 Code Review Process

1. All PRs require at least one approval
2. CI must pass (linting + syntax validation)
3. Breaking changes require discussion
4. Maintainers may request changes or clarification

## 🎯 Good First Issues

Looking for something to work on? Check issues labeled:
- `good first issue` - Simple tasks for newcomers
- `help wanted` - Features/fixes that need attention
- `documentation` - Improve docs and examples

## 📚 Resources

- [PowerShell Best Practices](https://poshcode.gitbooks.io/powershell-practice-and-style/)
- [PSScriptAnalyzer Rules](https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/rules/readme)
- [PowerShell Approved Verbs](https://learn.microsoft.com/powershell/scripting/developer/cmdlet/approved-verbs-for-windows-powershell-commands)

## 📧 Questions?

Feel free to open an issue for questions or discussion!

---

Thank you for contributing! 🙌
