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
# Unquoted YAML breaks or gets cut short on these. Some tools forgive it; strict ones don't.
$YamlSafeStart = '^[A-Za-z0-9]'
$YamlBreaking = ':(\s|$)|\s#'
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
    $head = @((Read-TextFile -FilePath $FilePath) -split '\r?\n' | Select-Object -First $PeopleOnlyLines)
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

function Test-SkillName {
    <#
    .SYNOPSIS
        Checks the frontmatter name is present, well formed and the same as the folder name.
    #>
    param(
        [string]$SkillName,
        [string]$Name
    )
    if (-not $Name) {
        New-Finding -Skill $SkillName -Check 'name' -Level 'error' -Message 'Frontmatter has no name.'
        return
    }

    if ($Name -cnotmatch $NamePattern -or $Name.Length -gt $NameMaxChars) {
        $message = "Name '$Name' must be lowercase letters, numbers and hyphens, up to $NameMaxChars characters."
        New-Finding -Skill $SkillName -Check 'name' -Level 'error' -Message $message
        return
    }

    if ($Name -cne $SkillName) {
        $message = "Name '$Name' does not match folder '$SkillName'. Tools skip the skill silently."
        New-Finding -Skill $SkillName -Check 'name-matches-folder' -Level 'error' -Message $message
    }
}

function Test-SkillDescription {
    <#
    .SYNOPSIS
        Checks the frontmatter description is present, within the limit and safe as unquoted YAML.
    #>
    param(
        [string]$SkillName,
        [string]$Description
    )
    if (-not $Description) {
        New-Finding -Skill $SkillName -Check 'description' -Level 'error' -Message 'Frontmatter has no description.'
        return
    }

    $characters = Get-CodePointCount -Text $Description
    if ($characters -gt $DescriptionMaxChars) {
        $message = "Description is $characters characters; the limit is $DescriptionMaxChars."
        New-Finding -Skill $SkillName -Check 'description' -Level 'error' -Message $message
    }
    if ($Description -notmatch $YamlSafeStart -or $Description -match $YamlBreaking) {
        $message = 'Description must start with a letter or number and have no colon or # beside a space.'
        New-Finding -Skill $SkillName -Check 'description-yaml' -Level 'error' -Message $message
    }
}

function Test-SkillWordBudget {
    <#
    .SYNOPSIS
        Checks the body against the word target (warning) and the cap (error).
    #>
    param(
        [string]$SkillName,
        [string]$Body
    )
    $words = @($Body -split '\s+' | Where-Object { $_ }).Count
    if ($words -gt $BodyMaxWords) {
        $message = "Body is $words words; the cap is $BodyMaxWords."
        New-Finding -Skill $SkillName -Check 'word-budget' -Level 'error' -Message $message
    }
    elseif ($words -gt $BodyTargetWords) {
        $message = "Body is $words words; the target is $BodyTargetWords."
        New-Finding -Skill $SkillName -Check 'word-budget' -Level 'warning' -Message $message
    }
}

function Test-SkillTestsFile {
    <#
    .SYNOPSIS
        Checks the skill has a tests.md.
    #>
    param(
        [System.IO.DirectoryInfo]$Folder
    )
    $testsFile = Join-Path -Path $Folder.FullName -ChildPath 'tests.md'
    if (-not (Test-Path -Path $testsFile -PathType Leaf)) {
        New-Finding -Skill $Folder.Name -Check 'tests-file' -Level 'error' -Message 'tests.md is missing.'
    }
}

function Test-SkillListed {
    <#
    .SYNOPSIS
        Checks the skill has a line in skill-index and in the README.
    #>
    param(
        [string]$SkillName,
        [string]$IndexText,
        [string]$ReadmeText
    )
    if ($SkillName -ne 'skill-index' -and -not $IndexText.Contains("``$SkillName``")) {
        $message = 'No line for this skill in skill-index.'
        New-Finding -Skill $SkillName -Check 'index-line' -Level 'error' -Message $message
    }
    if (-not $ReadmeText.Contains("skills/$SkillName/")) {
        $message = 'No line for this skill in the README.'
        New-Finding -Skill $SkillName -Check 'readme-line' -Level 'error' -Message $message
    }
}

function Test-SkillExtraFile {
    <#
    .SYNOPSIS
        Checks SKILL.md mentions every other file the model may need to read.
    #>
    param(
        [System.IO.DirectoryInfo]$Folder,
        [string]$SkillText
    )
    $extraFileNames = @(Get-ChildItem -LiteralPath $Folder.FullName -File |
            Where-Object { $NotMentionedFiles -cnotcontains $_.Name } |
            ForEach-Object { $_.Name })

    foreach ($fileName in (Get-SortedOrdinal -Value $extraFileNames)) {
        if ($SkillText.Contains($fileName)) { continue }
        if (Test-PeopleOnly -FilePath (Join-Path -Path $Folder.FullName -ChildPath $fileName)) { continue }

        $message = "$fileName is not mentioned in SKILL.md, so the model won't know when to read it."
        New-Finding -Skill $Folder.Name -Check 'file-mentioned' -Level 'warning' -Message $message
    }
}

function Test-SkillNested {
    <#
    .SYNOPSIS
        Checks no SKILL.md sits deeper in the folder: the Claude app imports each one as a real skill.
    #>
    param(
        [System.IO.DirectoryInfo]$Folder
    )
    $root = $Folder.FullName.TrimEnd('\', '/')
    $nestedPaths = @(Get-ChildItem -LiteralPath $root -File -Recurse |
            Where-Object { $_.Name -ceq 'SKILL.md' -and $_.DirectoryName -ne $root } |
            ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') })

    foreach ($nestedPath in (Get-SortedOrdinal -Value $nestedPaths)) {
        $message = "$nestedPath would be imported as a skill. Rename it."
        New-Finding -Skill $Folder.Name -Check 'nested-skill' -Level 'error' -Message $message
    }
}

function Test-SkillRealData {
    <#
    .SYNOPSIS
        Looks for real-looking SSNs in every text file, including subfolders.
    #>
    param(
        [System.IO.DirectoryInfo]$Folder
    )
    $root = $Folder.FullName.TrimEnd('\', '/')
    $relativePaths = @(Get-ChildItem -LiteralPath $root -File -Recurse |
            Where-Object { $ScannedSuffixes -contains $_.Extension } |
            ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') })

    foreach ($relativePath in (Get-SortedOrdinal -Value $relativePaths)) {
        $lines = (Read-TextFile -FilePath (Join-Path -Path $root -ChildPath $relativePath)) -split '\r?\n'
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match $SsnPattern) {
                # The value is never repeated (phi-safety): only where it is.
                $message = "Possible real SSN in $relativePath line $($i + 1)."
                New-Finding -Skill $Folder.Name -Check 'real-data' -Level 'error' -Message $message
            }
        }
    }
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
    $skillName = $Folder.Name
    $skillFile = Join-Path -Path $Folder.FullName -ChildPath 'SKILL.md'
    if (-not (Test-Path -Path $skillFile -PathType Leaf)) {
        return New-Finding -Skill $skillName -Check 'skill-file' -Level 'error' -Message 'SKILL.md is missing.'
    }

    $skillText = Read-TextFile -FilePath $skillFile
    $parsed = Read-Frontmatter -Text $skillText
    if ($null -eq $parsed) {
        $message = 'SKILL.md has no frontmatter between --- lines.'
        return New-Finding -Skill $skillName -Check 'frontmatter' -Level 'error' -Message $message
    }

    # The Python version runs the checks in the same order, so both list findings alike.
    # A missing field reads as $null, which the checks treat as blank.
    Test-SkillName -SkillName $skillName -Name $parsed.Fields['name']
    Test-SkillDescription -SkillName $skillName -Description $parsed.Fields['description']
    Test-SkillWordBudget -SkillName $skillName -Body $parsed.Body
    Test-SkillTestsFile -Folder $Folder
    Test-SkillListed -SkillName $skillName -IndexText $IndexText -ReadmeText $ReadmeText
    Test-SkillExtraFile -Folder $Folder -SkillText $skillText
    Test-SkillNested -Folder $Folder
    Test-SkillRealData -Folder $Folder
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
    $indexText = if (Test-Path -Path $indexFile -PathType Leaf) { Read-TextFile -FilePath $indexFile } else { '' }
    $readmeFile = Join-Path -Path $Path -ChildPath 'README.md'
    $readmeText = if (Test-Path -Path $readmeFile -PathType Leaf) { Read-TextFile -FilePath $readmeFile } else { '' }

    $folderNames = Get-SortedOrdinal @(Get-ChildItem -LiteralPath $skillsDir -Directory | ForEach-Object { $_.Name })
    if ($Skill) {
        $folderNames = @($folderNames | Where-Object { $_ -ceq $Skill })
        if ($folderNames.Count -eq 0) { throw "No skill folder named '$Skill' under $skillsDir." }
    }

    $findings = @(foreach ($folderName in $folderNames) {
            $folder = Get-Item -LiteralPath (Join-Path -Path $skillsDir -ChildPath $folderName)
            Test-SkillFolder -Folder $folder -IndexText $indexText -ReadmeText $readmeText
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
