# IT Support Toolkit

**Status: Draft reference material; practical validation pending.**

## Troubleshooting workflow
1. Confirm symptoms, scope, impact and recent changes.
2. Collect relevant evidence without exposing personal data.
3. Identify likely causes and test the least disruptive option.
4. Obtain approval before changes that affect other users.
5. Verify resolution with the affected user and document the outcome.

## Example: Windows client cannot access a website

| Check | Purpose |
|---|---|
| Confirm whether other websites work | Determine scope |
| `ipconfig /all` | Inspect address, gateway and DNS settings |
| `ping <gateway>` | Check local connectivity; ICMP may be blocked |
| `nslookup example.com` | Check DNS resolution |
| `Test-NetConnection example.com -Port 443` | Check TCP connectivity to HTTPS |

A failed ping alone does not prove a host is offline. Record the results before making configuration changes.

## Incident record template
- Ticket reference:
- Reported symptoms:
- Impact and urgency:
- Environment:
- Diagnostic steps and observations:
- Approved changes:
- Verification:
- Resolution or escalation:

Use simulated incidents or anonymised examples only. No real customer or employer data.

## Practice resources

- [Windows diagnostic PowerShell helper](windows-diagnostics.ps1) — draft, read-only, not yet tested.
- [Service desk practice scenarios](scenarios.md) — fictional exercises.

---

Part of the [Anurag Ponugoti technical portfolio](https://github.com/AnuragPonugoti). Learning materials are AI-assisted; practical results will be recorded only after execution.
