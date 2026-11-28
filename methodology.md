# Investigation method

1. Record source, permission, case ID and context. Preserve the original. A SHA-256 fingerprint supports later integrity comparisons; it does not prove origin or safety.
2. Inspect a working copy as text. Do not render remote images, visit embedded links or run attachments.
3. Compare sender, reply address and return path. Differences can be legitimate; investigate context.
4. Identify the receiving system's trusted Authentication-Results boundary. Arbitrary headers can be forged. This lab only extracts claims and does not verify them.
5. Inspect the actual destination domain and requested action. Urgency alone is insufficient. A passing authentication result for a lookalike domain does not establish a relationship with the claimed organization.
6. Record indicators and evidence. No external reputation service is required for these reserved training domains. Do not upload private mail, token-bearing URLs or confidential files to public scanners.
7. Combine evidence, choose a verdict and confidence, and state missing information. Failed authentication alone does not prove phishing; forwarding and configuration issues can affect results.
8. Recommend a proportional response. Verify payment changes through a previously established channel. Record any real containment separately; this lab performs none.

## Scope

The analyzer accepts only ASCII, text/plain, explicitly 7bit email files. It rejects HTML, multipart MIME and encoded bodies rather than silently providing incomplete results. It extracts text URLs, not attachments. It never fetches URLs, validates DNS, verifies signatures or automatically classifies mail. Broader EML support requires a MIME-aware parser and separate tests.

## References

- [Microsoft: troubleshoot email authentication](https://learn.microsoft.com/en-us/defender-office-365/email-authentication-troubleshoot)
- [Microsoft: email authentication overview](https://learn.microsoft.com/en-us/defender-office-365/email-authentication-about/)
- [IANA: example domains](https://www.iana.org/help/example-domains)

The reports are educational worked examples, not real incidents or proof of production detection performance.
