# Local validation

Executed Run-Lab.ps1 and Test-Analyzer.ps1 with Windows PowerShell on 2026-11-29.

Result: PASS. All three samples generated JSON evidence. Assertions covered SHA-256 accuracy, source preservation, URL host extraction, authentication claim extraction, absent authentication results, no-URL messages, folded headers, rejection of unsupported encoding, and prevention of overwriting the source.

Sample EML bytes are excluded from Git newline conversion so stored hashes remain reproducible after checkout. Generated timestamps are expected to differ between runs.

These checks validate the supported fixture workflow, not arbitrary email parsing or real-world phishing detection accuracy.
