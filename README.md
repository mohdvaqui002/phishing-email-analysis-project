# Phishing Email Analysis Lab

A beginner SOC portfolio project: preserve a sample, extract evidence offline, interpret sender identity and requested actions, and document a reasoned verdict.

**Status:** three synthetic training cases and worked reports. This is an educational lab, not a production mail scanner or a record of real incidents. All organization names and email authentication claims are fictional. Reserved example domains are used; do not add them to threat blocklists.

## Workflow

Sample email -> SHA-256 and header extraction -> sender/content review -> indicator record -> verdict with confidence -> response recommendation

## Run on GitHub (no local setup)

1. Open the repository's Actions tab.
2. Select **Analyze training emails**.
3. Click **Run workflow**, choose **main**, then click **Run workflow** again.
4. Open the new run. A green check means the tests, analysis and upload succeeded.
5. Under **Artifacts**, download **phishing-analysis-results** for the generated evidence and reports. Artifacts are retained for 14 days.

The workflow also runs on pushes and pull requests to main. It uses a GitHub-hosted Windows runner, requires no secrets and processes only the committed training samples. Results are downloadable artifacts; it does not commit generated evidence back to the repository. This is a batch analysis workflow, not a hosted website.

## Run on Windows

Requires Windows PowerShell 5.1 or PowerShell 7; no Python, paid services or external modules.

Open PowerShell in the project folder and run:

```powershell
.\scripts\Run-Lab.ps1
.\tests\Test-Analyzer.ps1
Get-Content .\cases\case-001\evidence.json
```

If local script execution policy blocks a reviewed script, run it with a process-only override (does not change machine policy):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Run-Lab.ps1
```

For an individual supported sample:

```powershell
.\scripts\Analyze-Email.ps1 -Path .\samples\case-001.eml -OutputPath .\cases\case-001\evidence.json
```

Evidence is generated locally and timestamps change when rerun. The source samples remain unchanged. The analyzer makes no network requests and does not execute email content.

## Included cases

| Case | Scenario | Worked verdict |
|---|---|---|
| 001 | Lookalike sender asks for password under time pressure | Phishing within the supplied scenario |
| 002 | Expected schedule from the stipulated organization | Likely legitimate |
| 003 | Payment-change request with missing context | Inconclusive |

Each folder under cases contains a report and, after running the lab, evidence.json. indicators.csv lists defanged training indicators. methodology.md explains the process and limits. templates/report-template.md is the blank investigation worksheet.

## Learn by investigating

Start with case 001. Spend 15 focused minutes reading the sample as text. Record the claimed organization, actual sender domain and requested action before reading its report. Compare your reasoning with the worked example; explain why claimed authentication passes do not settle the verdict. Continue to the next case only when you can support your conclusion with evidence.

## Scope and limitations

Only ASCII text/plain emails with explicit 7bit encoding are supported. HTML, attachments, multipart MIME and encoded bodies are rejected. Authentication results are extracted as unverified claims; no actual SPF/DKIM/DMARC checks occur. The tool provides evidence, not automated verdicts. Synthetic samples do not measure real-world detection accuracy.

Keep original private mail outside this repository. Publish only reviewed, sanitized evidence. No real mailbox access, credential changes, quarantine or outbound messages are performed.

## Portfolio description

Built a PowerShell-based offline email evidence extractor and documented three synthetic phishing-analysis scenarios, including a lookalike sender, an expected message and an inconclusive payment-change request. Recorded sample hashes, sender fields, defanged URLs, assessment limitations and recommended responses.

## Repository

Intended remote: https://github.com/mohdvaqui002/phishing-email-analysis-project

Local delivery does not imply publication to GitHub.
