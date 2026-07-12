# Personal Data Breach Notification Runbook

**NDPA requirement:** Notify NDPC within **72 hours** of becoming aware of a notifiable breach.  
**Owner:** Data Protection Officer  
**Last reviewed:** [YYYY-MM-DD]

## 1. What counts as a breach

Unauthorized or accidental access, disclosure, alteration, loss, or destruction of personal data that poses a risk to data subjects' rights and freedoms.

Examples for electricity platforms:
- Database dump exposing user phones, addresses, meter numbers
- Leaked API keys allowing bulk meter verification lookups
- Payment webhook logs exposed publicly
- Laptop with production DB credentials stolen

## 2. Severity tiers

| Tier | Description | NDPC notify? | User notify? |
|------|-------------|--------------|--------------|
| P1 Critical | Mass PII exposure, financial data | Yes — within 72h | Yes — without undue delay |
| P2 High | Limited PII, contained quickly | Assess with DPO | Likely yes |
| P3 Low | No personal data / encrypted with keys safe | No | No |

## 3. Immediate response (0–4 hours)

1. **Contain** — revoke keys, block IP, take affected service offline if needed
2. **Preserve evidence** — logs, timestamps, affected records count
3. **Notify DPO** — [dpo@email]
4. **Open incident ticket** — title: `BREACH-[date]-[short-name]`
5. **Assemble team** — Engineering lead, DPO, Legal, CEO

## 4. Assessment (4–24 hours)

- What data categories were affected?
- How many data subjects?
- Likely consequences for individuals?
- Was data encrypted? Were keys compromised?
- Root cause and ongoing risk?

Document in incident record template (appendix below).

## 5. NDPC notification (within 72 hours)

If notifiable, submit to NDPC including:

- Nature of breach
- Categories and approximate number of data subjects and records
- DPO contact details
- Likely consequences
- Measures taken or proposed

**NDPC portal:** [Add your filing URL/reference after registration]

## 6. Data subject notification

If high risk to individuals, notify affected users clearly and in plain language:

- What happened
- What data was involved
- What they should do (e.g. change password, monitor accounts)
- What we are doing
- DPO contact

Channels: email, in-app notification, SMS for critical cases.

## 7. Post-incident (within 14 days)

- Root cause analysis
- Remediation plan and owners
- Update DPIA and security controls
- Retain incident record for 7 years
- Optional: table-top exercise annually

## Incident record template

```
Incident ID:
Discovered by / date-time:
Contained by / date-time:
Description:
Data categories:
Est. records / subjects:
Root cause:
NDPC notified (Y/N) / date:
Users notified (Y/N) / date:
Remediation:
Sign-off (DPO):
```
