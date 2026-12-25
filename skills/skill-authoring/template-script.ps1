#Requires -Version 5.1
<#
.SYNOPSIS
    TEMPLATE for a script bundled with a skill. Replace the example (word counts) with the real job.

.DESCRIPTION
    Follows powershell-standards plus the skill-script contract in scripts.md.
    Its twin is template_script.py: same parameters, result fields and exit codes.
    Exit codes: 0 = nothing flagged, 1 = something flagged, 2 = the script could not run.
    Read-only. If the real job changes files, add -WhatIf support as in powershell-standards/template.ps1.

.PARAMETER Path
    Folder of .md files to measure.

.PARAMETER MaxWords
    Flag files with more words than this.

.PARAMETER AsJson
    Output the result as JSON, identical in shape to template_script.py --json.

.EXAMPLE
    .\Measure-TextFile.ps1 -Path '.\docs' -MaxWords 600 -AsJson
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$Path,

    [ValidateRange(1, 100000)]
    [int]$MaxWords = 600,

    [switch]$AsJson
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Measure-TextFile {
    <#
    .SYNOPSIS
        Counts the words in each .md file in a folder and flags any over the limit.

    .PARAMETER Path
        Folder of .md files to measure.

    .PARAMETER MaxWords
        Flag files with more words than this.

    .EXAMPLE
        Measure-TextFile -Path '.\docs' -MaxWords 600
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Path,
        [int]$MaxWords = 600
    )

    if (-not (Test-Path -Path $Path -PathType Container)) {
        throw "Folder not found: $Path. Pass an existing folder with -Path."
    }

    # Ordinal sort matches Python's sorted(), so both versions list items in the same order.
    $files = Get-ChildItem -LiteralPath $Path -Filter '*.md' | Where-Object { -not $_.PSIsContainer }
    $names = [string[]]@($files | ForEach-Object { $_.Name })
    [System.Array]::Sort($names, [System.StringComparer]::Ordinal)

    $items = @(foreach ($name in $names) {
            $filePath = Join-Path -Path $Path -ChildPath $name
            $text = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)
            $words = @($text -split '\s+' | Where-Object { $_ }).Count
            Write-Verbose "${name}: $words words"
            [PSCustomObject][ordered]@{ name = $name; words = $words; flagged = ($words -gt $MaxWords) }
        })

    [PSCustomObject][ordered]@{
        checked = $items.Count
        flagged = @($items | Where-Object { $_.flagged }).Count
        items = $items
    }
}

# Run only when executed, not when dot-sourced by tests.
if ($MyInvocation.InvocationName -ne '.') {
    try {
        $result = Measure-TextFile -Path $Path -MaxWords $MaxWords
    } catch {
        Write-Error -Message $_.Exception.Message -ErrorAction Continue
        exit 2
    }
    if ($AsJson) { $result | ConvertTo-Json -Depth 4 } else { $result }
    if ($result.flagged -gt 0) { exit 1 }
    exit 0
}
