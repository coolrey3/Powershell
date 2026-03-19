BeforeAll {
    # Import the script to test
    $scriptPath = "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1"
}

Describe "RegistryTool Script Tests" {
    Context "Script Validation" {
        It "Script file should exist" {
            Test-Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" | Should -Be $true
        }

        It "Script should not have syntax errors" {
            $errors = $null
            $null = [System.Management.Automation.PSParser]::Tokenize(
                (Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw),
                [ref]$errors
            )
            $errors.Count | Should -Be 0
        }
    }

    Context "Variable Definitions" {
        It "Should define registry keys array" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match '\$keys'
            $scriptContent | Should -Match 'VB and VBA Program Settings'
        }

        It "Should define subkeys array" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match '\$skeys'
            $scriptContent | Should -Match 'Graph'
            $scriptContent | Should -Match 'Recent'
        }

        It "Should define registry path" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'HKLM:\\Software'
        }
    }

    Context "Registry Operations" {
        It "Should contain registry path testing" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'test-path'
        }

        It "Should contain registry key creation" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'new-item'
        }

        It "Should contain registry property creation" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'new-itemproperty'
        }

        It "Should contain registry property retrieval" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'Get-ItemProperty'
        }
    }

    Context "Logging" {
        It "Should include Start-Transcript" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'Start-Transcript'
        }

        It "Should include Stop-Transcript" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'Stop-Transcript'
        }

        It "Should write to Event Log" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match 'Write-EventLog'
        }
    }

    Context "Arrays" {
        It "Should use arrays for tracking paths" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match '\$array\s*=\s*@\(\)'
        }

        It "Should use arrays for verification" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_RegistryTool.ps1" -Raw
            $scriptContent | Should -Match '\$verify\s*=\s*@\(\)'
        }
    }
}
