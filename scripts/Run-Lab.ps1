$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
foreach ($case in @('case-001', 'case-002', 'case-003')) {
    & "$PSScriptRoot/Analyze-Email.ps1" -Path "$root/samples/$case.eml" -OutputPath "$root/cases/$case/evidence.json"
}
