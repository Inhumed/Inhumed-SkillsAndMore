# PSScriptAnalyzer settings for SkillsAndMore PowerShell standards.
# Usage: Invoke-ScriptAnalyzer -Path .\ -Recurse -Settings .\PSScriptAnalyzerSettings.psd1
@{
    Severity     = @('Error', 'Warning', 'Information')

    ExcludeRules = @()

    Rules        = @{
        # Flag syntax that does not exist in Windows PowerShell 5.1.
        PSUseCompatibleSyntax      = @{
            Enable         = $true
            TargetVersions = @('5.1')
        }

        # Flag cmdlets and parameters missing from Windows PowerShell 5.1.
        # In Pester 5 tests it also flags every Should parameter, because 5.1 ships Pester 3.4. That is expected.
        PSUseCompatibleCommands    = @{
            Enable         = $true
            TargetProfiles = @(
                'win-48_x64_10.0.17763.0_5.1.17763.316_x64_4.0.30319.42000_framework'
            )
        }

        # Flag .NET types missing from .NET Framework.
        PSUseCompatibleTypes       = @{
            Enable         = $true
            TargetProfiles = @(
                'win-48_x64_10.0.17763.0_5.1.17763.316_x64_4.0.30319.42000_framework'
            )
        }

        PSPlaceOpenBrace           = @{
            Enable             = $true
            OnSameLine         = $true
            NewLineAfter       = $true
            IgnoreOneLineBlock = $true
        }

        PSPlaceCloseBrace          = @{
            Enable             = $true
            NewLineAfter       = $false
            IgnoreOneLineBlock = $true
            NoEmptyLineBefore  = $false
        }

        PSUseConsistentIndentation = @{
            Enable          = $true
            Kind            = 'space'
            IndentationSize = 4
        }

        PSUseConsistentWhitespace  = @{
            Enable = $true
        }

        PSAvoidUsingCmdletAliases  = @{
            Enable = $true
        }

        PSAvoidLongLines           = @{
            Enable            = $true
            MaximumLineLength = 120
        }
    }
}
