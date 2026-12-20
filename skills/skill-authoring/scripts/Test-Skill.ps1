#Requires -Version 5.1
<#
.SYNOPSIS
    Checks SkillsAndMore skill folders against the skill-authoring rules.

.DESCRIPTION
    PowerShell twin of check_skill.py: same checks, same result fields, same exit codes.
    Read-only: it never changes a file.
    Exit codes: 0 = no errors (warnings allowed), 1 = errors found, 2 = the script could not run.

.PARAMETER Path
    Repo root that holds the skills folder. Default: current folder.

.PARAMETER Skill
    Check only this skill folder.

.PARAMETER AsJson
    Output the full result as JSON, identical in shape to check_skill.py --json.

.EXAMPLE
    .\Test-Skill.ps1 -Path 'C:\Repos\Inhumed-SkillsAndMore'
    Returns the summary object; see its Findings property for details.

.EXAMPLE
    .\Test-Skill.ps1 -Path . -Skill 'git-standards' -AsJson
#>
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string]$Path = '.',

    [string]$Skill,

    [switch]$AsJson
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Limits come from skills/skill-authoring/SKILL.md step 4.
$NamePattern = '^[a-z0-9]+(-[a-z0-9]+)*$'
$NameMaxChars = 64          # Agent Skills standard limit.
$DescriptionMaxChars = 400  # SkillsAndMore rule; the standard allows 1024.
$BodyTargetWords = 400
$BodyMaxWords = 600
# A real-looking SSN. Fake ones start with 000 (see phi-safety), so they are skipped.
$SsnPattern = '\b(?!000)\d{3}-\d{2}-\d{4}\b'
$ScannedSuffixes = @('.md', '.ps1', '.psm1', '.psd1', '.py', '.template', '.csv', '.txt')
$NotMentionedFiles = @('SKILL.md', 'tests.md')
# A file whose first lines carry this note is for people, so SKILL.md needn't point to it.
$PeopleOnlyNote = 'for people, not the model'
$PeopleOnlyLines = 5

function New-Finding {
    <#
    .SYNOPSIS
        Returns one finding with the same fields as the Python version.
    #>
    param(
        [string]$Skill,
        [string]$Check,
        [string]$Level,
        [string]$Message
    )
    [PSCustomObject][ordered]@{ skill = $Skill; check = $Check; level = $Level; message = $Message }
}

function Read-TextFile {
    <#
    .SYNOPSIS
        Reads a file as UTF-8 on both 5.1 and 7, where the default encodings differ.
    #>
    param([string]$FilePath)
    [System.IO.File]::ReadAllText($FilePath, [System.Text.Encoding]::UTF8).TrimStart([char]0xFEFF)
}

function Get-CodePointCount {
    <#
    .SYNOPSIS
        Counts characters the way Python does, so an emoji counts once, not twice.
    #>
    param([string]$Text)
    @($Text.ToCharArray() | Where-Object { -not [char]::IsLowSurrogate($_) }).Count
}

function Get-SortedOrdinal {
    <#
    .SYNOPSIS
        Sorts strings by character code, matching Python's sorted(), so both versions list findings in the same order.
    #>
    param([string[]]$Value)
    if (-not $Value) { return @() }
    $copy = [string[]]$Value.Clone()
    [System.Array]::Sort($copy, [System.StringComparer]::Ordinal)
    $copy
}

function Test-PeopleOnly {
    <#
    .SYNOPSIS
        True when the file's first lines say it is for people, not the model.
    #>
    param([string]$FilePath)
    $head = @((Read-TextFile $FilePath) -split '\r?\n' | Select-Object -First $PeopleOnlyLines)
    @($head | Where-Object { $_.ToLowerInvariant().Contains($PeopleOnlyNote) }).Count -gt 0
}

function Read-Frontmatter {
    <#
    .SYNOPSIS
        Splits SKILL.md into frontmatter fields and body. Returns $null when there is no frontmatter.
    #>
    param([string]$Text)
    $lines = $Text -split '\r?\n'
    if ($lines.Count -eq 0 -or $lines[0].Trim() -ne '---') { return $null }
    for ($end = 1; $end -lt $lines.Count; $end++) {
        if ($lines[$end].Trim() -eq '---') {
            $fields = @{}
            foreach ($line in $lines[1..($end - 1)]) {
                if ($line -match '^([A-Za-z0-9_-]+):\s*(.*)$') { $fields[$Matches[1]] = $Matches[2].Trim() }
            }
            $body = if ($end + 1 -lt $lines.Count) { $lines[($end + 1)..($lines.Count - 1)] -join "`n" } else { '' }
            return @{ Fields = $fields; Body = $body }
        }
    }
    $null
}

function Test-SkillFolder {
    <#
    .SYNOPSIS
        Runs every check on one skill folder and returns its findings.

    .PARAMETER Folder
        The skill folder to check.

    .PARAMETER IndexText
        Text of skills/skill-index/SKILL.md.

    .PARAMETER ReadmeText
        Text of the repo README.

    .EXAMPLE
        Test-SkillFolder -Folder (Get-Item 'skills/git-standards') -IndexText $index -ReadmeText $readme
    #>
    param(
        [Parameter(Mandatory)][System.IO.DirectoryInfo]$Folder,
        [string]$IndexText = '',
        [string]$ReadmeText = ''
    )
    $name = $Folder.Name
    $skillFile = Join-Path -Path $Folder.FullName -ChildPath 'SKILL.md'
    if (-not (Test-Path -Path $skillFile -PathType Leaf)) {
        return New-Finding $name 'skill-file' 'error' 'SKILL.md is missing.'
    }

    $text = Read-TextFile $skillFile
    $parsed = Read-Frontmatter $text
    if ($null -eq $parsed) {
        return New-Finding $name 'frontmatter' 'error' 'SKILL.md has no frontmatter between --- lines.'
    }

    $skillName = if ($parsed.Fields.ContainsKey('name')) { $parsed.Fields['name'] } else { '' }
    if (-not $skillName) {
        New-Finding $name 'name' 'error' 'Frontmatter has no name.'
    }
    elseif ($skillName -cnotmatch $NamePattern -or $skillName.Length -gt $NameMaxChars) {
        New-Finding $name 'name' 'error' "Name '$skillName' must be lowercase letters, numbers and hyphens, up to $NameMaxChars characters."
    }
    elseif ($skillName -cne $name) {
        New-Finding $name 'name-matches-folder' 'error' "Name '$skillName' does not match folder '$name'. Tools skip the skill silently."
    }

    $description = if ($parsed.Fields.ContainsKey('description')) { $parsed.Fields['description'] } else { '' }
    $descriptionChars = Get-CodePointCount $description
    if (-not $description) {
        New-Finding $name 'description' 'error' 'Frontmatter has no description.'
    }
    elseif ($descriptionChars -gt $DescriptionMaxChars) {
        New-Finding $name 'description' 'error' "Description is $descriptionChars characters; the limit is $DescriptionMaxChars."
    }

    $words = @($parsed.Body -split '\s+' | Where-Object { $_ }).Count
    if ($words -gt $BodyMaxWords) {
        New-Finding $name 'word-budget' 'error' "Body is $words words; the cap is $BodyMaxWords."
    }
    elseif ($words -gt $BodyTargetWords) {
        New-Finding $name 'word-budget' 'warning' "Body is $words words; the target is $BodyTargetWords."
    }

    if (-not (Test-Path -Path (Join-Path -Path $Folder.FullName -ChildPath 'tests.md') -PathType Leaf)) {
        New-Finding $name 'tests-file' 'error' 'tests.md is missing.'
    }

    if ($name -ne 'skill-index' -and -not $IndexText.Contains("``$name``")) {
        New-Finding $name 'index-line' 'error' 'No line for this skill in skill-index.'
    }
    if (-not $ReadmeText.Contains("skills/$name/")) {
        New-Finding $name 'readme-line' 'error' 'No line for this skill in the README.'
    }

    $extras = @(Get-ChildItem -LiteralPath $Folder.FullName -File | Where-Object { $NotMentionedFiles -cnotcontains $_.Name } |
        ForEach-Object { $_.Name })
    foreach ($extra in (Get-SortedOrdinal $extras)) {
        if (-not $text.Contains($extra) -and -not (Test-PeopleOnly (Join-Path -Path $Folder.FullName -ChildPath $extra))) {
            New-Finding $name 'file-mentioned' 'warning' "$extra is not mentioned in SKILL.md, so the model won't know when to read it."
        }
    }

    $root = $Folder.FullName.TrimEnd('\', '/')
    $scanned = @(Get-ChildItem -LiteralPath $Folder.FullName -File -Recurse |
        Where-Object { $ScannedSuffixes -contains $_.Extension } |
        ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') })
    foreach ($relative in (Get-SortedOrdinal $scanned)) {
        $lines = (Read-TextFile (Join-Path -Path $root -ChildPath $relative)) -split '\r?\n'
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match $SsnPattern) {
                # The value is never repeated (phi-safety): only where it is.
                New-Finding $name 'real-data' 'error' "Possible real SSN in $relative line $($i + 1)."
            }
        }
    }
}

function Test-SkillLibrary {
    <#
    .SYNOPSIS
        Checks every skill under <Path>/skills, or one named skill, and returns the summary.

    .PARAMETER Path
        Repo root that holds the skills folder.

    .PARAMETER Skill
        Check only this skill folder.

    .EXAMPLE
        Test-SkillLibrary -Path 'C:\Repos\Inhumed-SkillsAndMore'
    #>
    param(
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Path,
        [string]$Skill
    )
    $skillsDir = Join-Path -Path $Path -ChildPath 'skills'
    if (-not (Test-Path -Path $skillsDir -PathType Container)) {
        throw "No skills folder under $Path. Pass the repo root with -Path."
    }
    $indexFile = Join-Path -Path (Join-Path -Path $skillsDir -ChildPath 'skill-index') -ChildPath 'SKILL.md'
    $indexText = if (Test-Path -Path $indexFile -PathType Leaf) { Read-TextFile $indexFile } else { '' }
    $readmeFile = Join-Path -Path $Path -ChildPath 'README.md'
    $readmeText = if (Test-Path -Path $readmeFile -PathType Leaf) { Read-TextFile $readmeFile } else { '' }

    $folderNames = Get-SortedOrdinal @(Get-ChildItem -LiteralPath $skillsDir -Directory | ForEach-Object { $_.Name })
    if ($Skill) {
        $folderNames = @($folderNames | Where-Object { $_ -ceq $Skill })
        if ($folderNames.Count -eq 0) { throw "No skill folder named '$Skill' under $skillsDir." }
    }

    $findings = @(foreach ($folderName in $folderNames) {
            Test-SkillFolder -Folder (Get-Item -LiteralPath (Join-Path -Path $skillsDir -ChildPath $folderName)) `
                -IndexText $indexText -ReadmeText $readmeText
        })
    [PSCustomObject][ordered]@{
        checked  = @($folderNames).Count
        errors   = @($findings | Where-Object { $_.level -eq 'error' }).Count
        warnings = @($findings | Where-Object { $_.level -eq 'warning' }).Count
        findings = $findings
    }
}

# Run only when executed, not when dot-sourced by tests.
if ($MyInvocation.InvocationName -ne '.') {
    try {
        $result = Test-SkillLibrary -Path $Path -Skill $Skill
    }
    catch {
        Write-Error -Message $_.Exception.Message -ErrorAction Continue
        exit 2
    }
    if ($AsJson) { $result | ConvertTo-Json -Depth 4 } else { $result }
    if ($result.errors -gt 0) { exit 1 }
    exit 0
}
