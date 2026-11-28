param(
    [Parameter(Mandatory=$true)][string]$Path,
    [Parameter(Mandatory=$true)][string]$OutputPath
)
$ErrorActionPreference = 'Stop'
$resolved = (Resolve-Path -LiteralPath $Path).Path
if ([IO.Path]::GetFullPath($OutputPath) -eq $resolved) { throw 'Output must not overwrite the sample.' }
$raw = [IO.File]::ReadAllText($resolved)
$parts = ([regex]'\r?\n\r?\n').Split($raw, 2)
if ($parts.Count -ne 2) { throw 'Expected an email header and body separated by a blank line.' }
$headers = @{}
$unfolded = [regex]::Replace($parts[0], '\r?\n[ \t]+', ' ')
foreach ($line in ($unfolded -split '\r?\n')) {
    if ($line -match '^([^: ]+):\s*(.*)$') {
        $key = $Matches[1].ToLowerInvariant()
        if (-not $headers.ContainsKey($key)) { $headers[$key] = @() }
        $headers[$key] += $Matches[2]
    }
}
$ctype = ($headers['content-type'] -join ' ')
$encoding = ($headers['content-transfer-encoding'] -join ' ')
if ($ctype -notmatch '^text/plain\b' -or $encoding -notmatch '^7bit$' -or $raw -match '[^\x00-\x7F]') {
    throw 'Supported scope: ASCII text/plain with explicit 7bit encoding. MIME attachments, HTML and encoded bodies require a MIME-aware analyzer.'
}
$urls = @([regex]::Matches($parts[1], 'https?://[^\s<>"'']+') | ForEach-Object { $_.Value.TrimEnd('.', ',', ')', ';') } | Sort-Object -Unique)
$urlEvidence = @($urls | ForEach-Object {
    $uri = $null
    if ([uri]::TryCreate($_, [UriKind]::Absolute, [ref]$uri)) {
        [pscustomobject]@{ url_defanged = ($_ -replace '^https','hxxps' -replace '^http','hxxp' -replace '\.', '[.]'); host_defanged = ($uri.DnsSafeHost -replace '\.', '[.]') }
    }
})
$evidence = [ordered]@{
    sample = [IO.Path]::GetFileName($resolved)
    sha256 = (Get-FileHash -LiteralPath $resolved -Algorithm SHA256).Hash.ToLowerInvariant()
    analyzed_at_utc = [DateTime]::UtcNow.ToString('o')
    from = @($headers['from'] | Where-Object { $null -ne $_ })
    reply_to = @($headers['reply-to'] | Where-Object { $null -ne $_ })
    return_path = @($headers['return-path'] | Where-Object { $null -ne $_ })
    subject = @($headers['subject'] | Where-Object { $null -ne $_ })
    received = @($headers['received'] | Where-Object { $null -ne $_ })
    authentication_results_claimed = @($headers['authentication-results'] | Where-Object { $null -ne $_ })
    urls = $urlEvidence
    limitations = @('No network requests or attachment execution.', 'Authentication headers are unverified claims; no SPF, DKIM or DMARC verification is performed.', 'Only ASCII text/plain 7bit emails are supported.', 'No automated verdict. Review evidence in context.')
}
$parent = Split-Path -Parent ([IO.Path]::GetFullPath($OutputPath))
New-Item -ItemType Directory -Force -Path $parent | Out-Null
$evidence | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $OutputPath -Encoding UTF8
Write-Output "Evidence saved: $OutputPath"
