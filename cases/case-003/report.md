# Case 003: Unverified payment-change request

**Synthetic training case.** No previous supplier relationship or approved alternate domain is provided. See evidence.json for the sample hash and extracted fields.

## Evidence and reasoning

- Requests a bank-detail change, a sensitive financial action.
- Reply-To uses vendor-payments[.]example rather than vendor[.]example.
- A different return path could reflect forwarding; it does not establish fraud.
- Authentication results are absent, not failed.
- No links or attachments are present. Their absence does not establish safety.

## Verdict

**Inconclusive; suspicious payment-change request.** There is insufficient evidence to confirm either fraud or an authorized supplier change. Confidence is low in either binary classification.

## Recommended response

Pause the requested payment change and verify through previously established supplier contact details, not contact details supplied in this message. Request trusted delivery records if available. These are recommendations only; no payment or communication occurred.
