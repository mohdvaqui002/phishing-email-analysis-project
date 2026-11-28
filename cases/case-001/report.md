# Case 001: Credential request using a lookalike identity

**Synthetic training case.** Scenario context: the organization uses northstar.example. All authentication values in the sample are fabricated, not verified results. File hash and extracted fields are in evidence.json.

## Evidence and reasoning

| Observation | Meaning |
|---|---|
| Sender domain is northstar-support[.]example | Differs from the independently stipulated organization domain |
| Reply address uses account-review[.]example | Another identity requiring explanation; mismatch alone is not proof |
| Requests a password at hxxps://northstar-support[.]example/verify | Credential request at a domain not established as belonging to the organization |
| Threatens closure in 30 minutes and discourages service-desk contact | Pressure combined with an attempt to prevent independent verification |
| Header claims SPF, DKIM and DMARC pass | These are fabricated claims for the lookalike domain, not proof of affiliation |

## Verdict

**Phishing, high confidence within the stipulated training scenario.** The credential request, unrecognized identity and discouragement of verification jointly support the verdict. No live site or credentials were involved.

## Recommended response

Report the email and verify via the known service desk. If this were a real incident involving entered credentials, follow the organization's credential-compromise response process. No blocking, reporting or account changes were performed by this lab.

## Limits

No DNS, signature, reputation or destination checks were performed. This conclusion depends on the provided fictional organization context.
