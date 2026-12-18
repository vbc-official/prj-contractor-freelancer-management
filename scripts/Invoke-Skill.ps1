<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-contractor-freelancer-management.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-contractor-freelancer-management'
)

$ErrorActionPreference = 'Stop'
$SkillId = '449'
$SkillSlug = 'prj-contractor-freelancer-management'
$RepoUrl = 'https://github.com/vbc-official/prj-contractor-freelancer-management.git'

$RequiredInputs = @(
    @{ Field = 'Deliverable Scope & Timeline'; Detail = 'Exact outputs required, target dates, and budget/rate structure.' },
    @{ Field = 'Legal & Compliance Needs'; Detail = 'MSA/SOW template, IP assignment, NDA, and worker-classification rules.' },
    @{ Field = 'Internal Point of Contact'; Detail = 'Single internal owner managing briefs, reviews, and invoice approvals.' },
    @{ Field = 'Access & Tooling Needs'; Detail = 'Minimum repositories, staging environments, or docs needed.' }
)
$Checklist = @(
    'Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment.',
    'Contractor Onboarding & Least-Privilege Access Checklist (with expiry date).',
    'Milestone QA Sign-Off & Invoice Approval Log.',
    'Final Handover & Access Revocation Checklist.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Scoping Milestones, IP Assignment, and QA for External Contractors'
            Category = 'Operations, Projects & Leadership'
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
