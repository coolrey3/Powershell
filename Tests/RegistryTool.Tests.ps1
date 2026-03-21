BeforeAll {
    $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
    
    # Mock registry operations to avoid actual system changes
    Mock New-Item { } -ModuleName 'Microsoft.PowerShell.Management'
    Mock New-ItemProperty { } -ModuleName 'Microsoft.PowerShell.Management'
    Mock Test-Path { $false } -ModuleName 'Microsoft.PowerShell.Management'
    Mock Write-EventLog { }
}

Describe 'Mercedes_Raymundo_RegistryTool.ps1' {
    Context 'Script Syntax and Structure' {
        It 'Should have valid PowerShell syntax' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $errors = $null
            $null = [System.Management.Automation.PSParser]::Tokenize(
                (Get-Content -Path $scriptPath -Raw), 
                [ref]$errors
            )
            $errors.Count | Should -Be 0
        }
        
        It 'Should contain registry paths' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            $content | Should -Match 'HKLM:'
        }
    }
    
    Context 'Registry Key Validation' {
        It 'Should reference Software registry hive' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            $content | Should -Match 'Software'
        }
        
        It 'Should include VB and VBA Program Settings' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            $content | Should -Match 'VB and VBA Program Settings'
        }
        
        It 'Should include Power Analysis key' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            $content | Should -Match 'Power Analysis'
        }
    }
    
    Context 'Event Logging' {
        It 'Should use Write-EventLog for logging' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            $content | Should -Match 'Write-EventLog'
        }
    }
    
    Context 'Error Handling' {
        It 'Should contain try-catch blocks or error handling' {
            $scriptPath = Join-Path $PSScriptRoot '..' 'Mercedes_Raymundo_RegistryTool.ps1'
            $content = Get-Content -Path $scriptPath -Raw
            # Check for basic error handling patterns
            ($content -match 'try' -or $content -match '\$Error' -or $content -match 'ErrorAction') | Should -Be $true
        }
    }
}
