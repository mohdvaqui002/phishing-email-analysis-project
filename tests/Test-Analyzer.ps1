$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$temp = Join-Path ([IO.Path]::GetTempPath()) ('phishing-test-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $temp | Out-Null
function Assert($condition, $message) { if (-not $condition) { throw $message } }
foreach ($case in @('case-001','case-002','case-003')) {
    $sample = "$root/samples/$case.eml"
    $before = (Get-FileHash -LiteralPath $sample).Hash
    & "$root/scripts/Analyze-Email.ps1" -Path $sample -OutputPath "$temp/$case.json"
    $result = Get-Content -Raw "$temp/$case.json" | ConvertFrom-Json
    Assert ($result.sha256 -eq $before.ToLowerInvariant()) 'Hash mismatch'
    Assert ((Get-FileHash -LiteralPath $sample).Hash -eq $before) 'Sample changed'
    if ($case -eq 'case-001') {
        Assert ($result.urls[0].host_defanged -eq 'northstar-support[.]example') 'Incorrect domain extraction'
        Assert ($result.authentication_results_claimed[0] -match 'dmarc=pass') 'Authentication claim missing'
    }
    if ($case -eq 'case-003') {
        Assert ($result.urls.Count -eq 0) 'Unexpected URL'
        Assert ($result.authentication_results_claimed.Count -eq 0) 'Invented authentication result'
    }
}
$folded = (Get-Content -Raw "$root/samples/case-001.eml").Replace('Subject: Your Northstar account closes in 30 minutes', "Subject: Your Northstar`r`n account closes in 30 minutes")
Set-Content -LiteralPath "$temp/folded.eml" -Value $folded -Encoding Ascii
& "$root/scripts/Analyze-Email.ps1" -Path "$temp/folded.eml" -OutputPath "$temp/folded.json"
$result = Get-Content -Raw "$temp/folded.json" | ConvertFrom-Json
Assert ($result.subject[0] -eq 'Your Northstar account closes in 30 minutes') 'Header unfolding failed'
$bad = $folded.Replace('Content-Transfer-Encoding: 7bit','Content-Transfer-Encoding: base64')
Set-Content -LiteralPath "$temp/unsupported.eml" -Value $bad -Encoding Ascii
$rejected = $false
try { & "$root/scripts/Analyze-Email.ps1" -Path "$temp/unsupported.eml" -OutputPath "$temp/bad.json" } catch { $rejected = $true }
Assert $rejected 'Unsupported encoding was silently accepted'
$rejected = $false
try { & "$root/scripts/Analyze-Email.ps1" -Path "$temp/folded.eml" -OutputPath "$temp/folded.eml" } catch { $rejected = $true }
Assert $rejected 'Sample overwrite was allowed'
Write-Output 'PASS: three cases, hashes, source preservation, URLs, missing authentication, folded headers, unsupported encoding and overwrite protection.'
Write-Output "Temporary test evidence: $temp"
