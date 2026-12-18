<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-grant-non-dilutive-funding-app.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-grant-non-dilutive-funding-app'
)

$ErrorActionPreference = 'Stop'
$SkillId = '399'
$SkillSlug = 'str-grant-non-dilutive-funding-app'
$RepoUrl = 'https://github.com/vbc-official/str-grant-non-dilutive-funding-app.git'

$RequiredInputs = @(
    @{ Field = 'Grant Solicitation / RFP'; Detail = 'Official funding announcement, eligibility rules, award cap, and submission deadline.' },
    @{ Field = 'Technical Innovation Scope'; Detail = 'Core technical risk/hypothesis, preliminary data, and 6-24 month R&D work packages.' },
    @{ Field = 'Team & Partner Credentials'; Detail = 'PI/founder bios, academic sub-awardees, and letters of commercial support.' },
    @{ Field = 'Project Budget & Cash Flow'; Detail = 'Direct labor, equipment, subcontracts, indirect rate, and reimbursement vs advance rules.' }
)
$Checklist = @(
    'Grant Fit & Cash-Flow Lag Go/No-Go Scorecard',
    'Specific Aims and Quantitative Technical Milestone Matrix',
    'Compliant Line-Item Budget and Budget Justification',
    'Commercialization Narrative, Letters of Support Checklist, and Red-Team Rubric Review'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Structuring Non-Dilutive R&D Grant and Innovation Award Applications'
            Category = 'Startup, SaaS & Business Finance'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
