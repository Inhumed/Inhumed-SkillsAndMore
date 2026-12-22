#Requires -Version 5.1
#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '5.0.0'; MaximumVersion = '5.99.99' }
<#
.SYNOPSIS
    TEMPLATE Pester 5 tests for template-script.ps1.
    Copy into the skill's scripts/tests/ folder and rename with the script.
#>

BeforeAll {
    $scriptPath = Join-Path -Path $PSScriptRoot -ChildPath 'template-script.ps1'
    # Dot-source so the functions load without running the script.
    . $scriptPath -Path 'unused'
    $hostPath = (Get-Process -Id $PID).Path
}

Describe 'Measure-TextFile' {
    BeforeEach {
        # Fake files only, in Pester's TestDrive sandbox.
        $folder = Join-Path -Path $TestDrive -ChildPath 'docs'
        New-Item -Path $folder -ItemType Directory -Force | Out-Null
        Set-Content -Path (Join-Path -Path $folder -ChildPath 'short.md') -Value 'one two three'
        Set-Content -Path (Join-Path -Path $folder -ChildPath 'long.md') -Value ('word ' * 11)
        Set-Content -Path (Join-Path -Path $folder -ChildPath 'ignored.txt') -Value ('word ' * 50)
    }

    Context 'Normal input' {
        It 'counts .md files and flags the long one' {
            $result = Measure-TextFile -Path $folder -MaxWords 10

            $result.checked | Should -Be 2
            $result.flagged | Should -Be 1
            $result.items.name | Should -Be @('long.md', 'short.md')
        }

        It 'handles an empty folder' {
            $empty = Join-Path -Path $TestDrive -ChildPath 'empty'
            New-Item -Path $empty -ItemType Directory | Out-Null

            (Measure-TextFile -Path $empty).checked | Should -Be 0
        }
    }

    Context 'Bad input' {
        It 'throws when the folder is missing' {
            { Measure-TextFile -Path (Join-Path -Path $TestDrive -ChildPath 'missing') } | Should -Throw '*not found*'
        }
    }

    Context 'Exit codes' {
        It 'exits 1 when something is flagged' {
            & $hostPath -NoProfile -File $scriptPath -Path $folder -MaxWords 10 | Out-Null
            $LASTEXITCODE | Should -Be 1
        }

        It 'exits 0 when nothing is flagged' {
            & $hostPath -NoProfile -File $scriptPath -Path $folder | Out-Null
            $LASTEXITCODE | Should -Be 0
        }

        It 'exits 2 when it cannot run' {
            $missingPath = Join-Path -Path $TestDrive -ChildPath 'missing'
            & $hostPath -NoProfile -File $scriptPath -Path $missingPath 2>&1 | Out-Null
            $LASTEXITCODE | Should -Be 2
        }
    }
}
