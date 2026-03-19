BeforeAll {
    # Import the script to test
    $scriptPath = "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1"
}

Describe "ApplicationTool Script Tests" {
    Context "Script Validation" {
        It "Script file should exist" {
            Test-Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" | Should -Be $true
        }

        It "Script should not have syntax errors" {
            $errors = $null
            $null = [System.Management.Automation.PSParser]::Tokenize(
                (Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw),
                [ref]$errors
            )
            $errors.Count | Should -Be 0
        }
    }

    Context "Variable Definitions" {
        It "Should define download URLs" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw
            $scriptContent | Should -Match '\$download32'
            $scriptContent | Should -Match '\$download64'
        }

        It "Should define log folder path" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw
            $scriptContent | Should -Match '\$logfolder'
        }
    }

    Context "Architecture Detection Logic" {
        It "Should contain architecture detection code" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw
            $scriptContent | Should -Match 'OSArchitecture'
            $scriptContent | Should -Match '64-bit'
            $scriptContent | Should -Match '32[- ]bit'
        }
    }

    Context "Logging" {
        It "Should include Start-Transcript" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw
            $scriptContent | Should -Match 'Start-Transcript'
        }

        It "Should include Stop-Transcript" {
            $scriptContent = Get-Content -Path "$PSScriptRoot/../Mercedes_Raymundo_ApplicationTool.ps1" -Raw
            $scriptContent | Should -Match 'Stop-Transcript'
        }
    }
}
