#Requires -Version 5.1
#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '5.0.0'; MaximumVersion = '5.99.99' }
<#
.SYNOPSIS
    Pester 5 tests for Test-Skill.ps1. Uses the same fixture and expected.json as test_check_skill.py.
#>

BeforeAll {
    $scriptPath = Join-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -ChildPath 'Test-Skill.ps1'
    # Dot-source so the functions load without running the script.
    . $scriptPath
    $fixture = Join-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath 'fixtures') -ChildPath 'library'
    $expectedPath = Join-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath 'fixtures') -ChildPath 'expected.json'
    $expected = [System.IO.File]::ReadAllText($expectedPath) | ConvertFrom-Json
    $repoRoot = (Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath '../../../..')).Path
    $hostPath = (Get-Process -Id $PID).Path
}

Describe 'Test-SkillLibrary' {
    Context 'Fixture library' {
        It 'returns the same findings as expected.json' {
            $result = Test-SkillLibrary -Path $fixture

            $result.checked | Should -Be $expected.checked
            $result.errors | Should -Be $expected.errors
            $result.warnings | Should -Be $expected.warnings
            ($result.findings | ConvertTo-Json -Compress) | Should -Be ($expected.findings | ConvertTo-Json -Compress)
        }

        It 'checks one skill with -Skill' {
            $result = Test-SkillLibrary -Path $fixture -Skill 'good-skill'

            $result.checked | Should -Be 1
            $result.errors | Should -Be 0
        }
    }

    Context 'Bad input' {
        It 'throws when there is no skills folder' {
            { Test-SkillLibrary -Path $TestDrive } | Should -Throw '*No skills folder*'
        }

        It 'throws for an unknown skill' {
            { Test-SkillLibrary -Path $fixture -Skill 'nope' } | Should -Throw "*No skill folder named 'nope'*"
        }
    }

    Context 'Real data' {
        It 'flags a real-looking SSN without repeating it' {
            $library = Join-Path -Path $TestDrive -ChildPath 'library'
            Copy-Item -Path $fixture -Destination $library -Recurse
            # Built at run time so no real-looking value is ever stored in the repo.
            $value = @('123', '45', '6789') -join '-'
            $csv = Join-Path -Path (Join-Path -Path (Join-Path -Path $library -ChildPath 'skills') -ChildPath 'good-skill') -ChildPath 'data.csv'
            [System.IO.File]::WriteAllText($csv, "id`n$value`n000-12-3456`n")

            $findings = (Test-SkillLibrary -Path $library -Skill 'good-skill').findings
            $real = @($findings | Where-Object { $_.check -eq 'real-data' })

            $real.Count | Should -Be 1
            $real[0].message | Should -BeLike '*data.csv line 2*'
            ($findings | ConvertTo-Json) | Should -Not -BeLike "*$value*"
        }
    }

    Context 'Skills library' {
        It 'has no errors' {
            (Test-SkillLibrary -Path $repoRoot).errors | Should -Be 0
        }
    }
}

Describe 'Test-Skill.ps1 exit codes' {
    It 'exits 1 when there are errors' {
        & $hostPath -NoProfile -File $scriptPath -Path $fixture -AsJson | Out-Null
        $LASTEXITCODE | Should -Be 1
    }

    It 'exits 0 when clean' {
        & $hostPath -NoProfile -File $scriptPath -Path $fixture -Skill 'good-skill' | Out-Null
        $LASTEXITCODE | Should -Be 0
    }

    It 'exits 2 when it cannot run' {
        & $hostPath -NoProfile -File $scriptPath -Path $TestDrive 2>&1 | Out-Null
        $LASTEXITCODE | Should -Be 2
    }
}
