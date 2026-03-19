# Contributing to PowerShell Scripts

Thank you for considering contributing to this project! This document outlines the process and standards for contributions.

## 🚀 Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/Powershell.git`
3. Create a feature branch: `git checkout -b feature/your-feature-name`

## 📝 Development Guidelines

### Code Style

- Follow [PowerShell Best Practices](https://docs.microsoft.com/en-us/powershell/scripting/developer/cmdlet/cmdlet-development-guidelines)
- Use clear, descriptive variable names
- Add comments for complex logic
- Use proper indentation (4 spaces)
- Place opening braces on the same line as the statement

### Example:
```powershell
# Good
if ($condition) {
    Write-Output "Condition met"
}

# Avoid
if($condition){Write-Output "Condition met"}
```

## 🧪 Testing Requirements

All changes must include tests:

1. **Unit Tests**: Test individual functions and logic
2. **Integration Tests**: Test script execution flow
3. **Validation Tests**: Ensure no syntax errors

### Running Tests

```powershell
# Install Pester if not already installed
Install-Module -Name Pester -Force -SkipPublisherCheck

# Run all tests
Invoke-Pester -Path ./Tests -Output Detailed

# Run specific test
Invoke-Pester -Path ./Tests/YourScript.Tests.ps1
```

### Test Coverage

- Aim for at least 70% code coverage
- All public functions must have tests
- Test both success and failure scenarios
- Include edge case testing

## 🔍 Code Quality

### PSScriptAnalyzer

Run PSScriptAnalyzer before submitting:

```powershell
# Install PSScriptAnalyzer
Install-Module -Name PSScriptAnalyzer -Force

# Run analysis
Invoke-ScriptAnalyzer -Path . -Recurse -Settings PSScriptAnalyzerSettings.psd1
```

Fix all errors and warnings before submitting your PR.

## 📤 Submitting Changes

### Commit Messages

Use clear, descriptive commit messages:

```
feat: Add new feature description
fix: Resolve bug with specific component
docs: Update README with installation steps
test: Add tests for registry operations
refactor: Improve error handling in ApplicationTool
```

### Pull Request Process

1. **Update Tests**: Add or update tests for your changes
2. **Run Linting**: Ensure PSScriptAnalyzer passes
3. **Run Tests**: Ensure all tests pass
4. **Update Documentation**: Update README.md if needed
5. **Create PR**: Provide a clear description of changes

### PR Description Template

```markdown
## Description
Brief description of the changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Tests pass locally
- [ ] PSScriptAnalyzer passes
- [ ] Added new tests for changes

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No new warnings introduced
```

## 🐛 Bug Reports

When reporting bugs, include:

- PowerShell version (`$PSVersionTable`)
- Operating system version
- Steps to reproduce
- Expected behavior
- Actual behavior
- Error messages (if any)

## 💡 Feature Requests

For feature requests, provide:

- Clear description of the feature
- Use case / problem it solves
- Proposed implementation (if applicable)
- Any relevant examples

## 🔒 Security

If you discover a security vulnerability:

1. **Do NOT** open a public issue
2. Email the maintainer directly
3. Provide detailed information about the vulnerability
4. Allow time for a fix before public disclosure

## 📜 Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help others learn and grow
- Maintain a positive environment

## ❓ Questions

If you have questions:

1. Check existing issues and discussions
2. Review documentation
3. Open a new issue with the "question" label

## 🎯 Good First Issues

Look for issues labeled `good first issue` - these are great starting points for new contributors!

## 📚 Resources

- [PowerShell Documentation](https://docs.microsoft.com/en-us/powershell/)
- [Pester Documentation](https://pester.dev/)
- [PSScriptAnalyzer Rules](https://github.com/PowerShell/PSScriptAnalyzer/blob/master/RuleDocumentation/README.md)

---

Thank you for contributing! 🙏
