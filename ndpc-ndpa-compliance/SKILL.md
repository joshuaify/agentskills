---
name: ndpc-ndpa-compliance
description: >-
  Implements Nigeria Data Protection Act (NDPA 2023) and NDPC compliance for web,
  mobile, and API projects. Covers privacy notices, registration consent, cookie
  banners, DPO contact, DPIA templates, data-sharing agreements, and breach
  notification. Use when the user mentions NDPC, NDPA, data protection, privacy
  notice, DPIA, DPO, consent checkbox, cookie notice, or breach notification.
---

# NDPC / NDPA compliance

## When this skill applies

Use when building or reviewing any project that collects Nigerian users' personal data (names, phones, addresses, payment data, meter numbers, KYC, etc.).

## Compliance checklist

Copy and track:

```
NDPA readiness:
- [ ] NDPC registration completed (organizational — display ref on privacy notice)
- [ ] Standalone privacy notice (not buried in FAQ or terms)
- [ ] Lawful basis stated per processing purpose
- [ ] Retention periods documented
- [ ] Data subject rights + exercise process
- [ ] DPO name and contact published
- [ ] Registration consent checkbox + privacy/terms links
- [ ] Server-side consent audit trail (user_id, type, version, IP, timestamp)
- [ ] Cookie policy page + banner before non-essential cookies/analytics
- [ ] DPIA completed for high-risk processing (Section 28 NDPA)
- [ ] Data-processing agreements with processors (DISCOs, gateways, SMS/email)
- [ ] Breach notification runbook (NDPC within 72 hours)
```

## Code vs organizational

| Item | Code | Organizational |
|------|------|----------------|
| NDPC registration | Display number from admin config | Register with NDPC |
| Privacy notice | Page + CMS fields for DPO/registration | Legal review of wording |
| Consent at signup | Checkbox + API validation + audit table | Policy version management |
| Cookie banner | UI + gate analytics scripts | Cookie policy content |
| DPIA | Template in `docs/compliance/` | Complete and sign off |
| DISCO/payment DPAs | Policy disclosure of recipients | Execute signed agreements |
| Breach procedure | Public summary on privacy page | Internal runbook + drills |

## Default implementation pattern

### 1. Admin-configurable legal metadata

Expose via public appconfig (or env for smaller apps):

- `dpo_name`, `dpo_email`
- `ndpc_registration_number`
- `privacy_policy_version`, `privacy_policy_effective_date`
- `cookie_policy`, `enableCookieNotification`

### 2. Registration consent (API-enforced)

Require on all account-creation paths:

```json
{ "accept_terms": true, "accept_privacy": true }
```

Store in `user_consents` (or equivalent):

```
user_id, consent_type (terms|privacy), policy_version, ip_address, user_agent, accepted_at
```

Apply to: full signup, merchant signup, and phone-auto-create (minimal registration).

### 3. Privacy notice page

Standalone route (`/privacy`). Required sections:

1. Controller identity
2. Categories of personal data
3. Purposes and **lawful basis** (contract, legal obligation, legitimate interest, consent)
4. Recipients / processors (DISCOs, payment gateways, messaging vendors)
5. **Retention periods**
6. **Data subject rights** under NDPA
7. **DPO contact** + NDPC registration number
8. Cross-border transfers (if any)
9. Security measures (brief)
10. Breach notification summary
11. Cookie policy link
12. How to exercise rights / delete account

### 4. Cookie consent

- Banner on first visit when `enableCookieNotification` is on
- Store choice in `localStorage` (`cookie_consent`: `accepted` | `rejected`)
- **Do not load** Google Analytics, chat widgets, or marketing pixels until accepted
- Essential cookies (auth session) disclosed as necessary — no banner block needed for those alone

### 5. Mobile parity

- Same consent checkbox on signup screens
- Links to web legal pages (or in-app WebView)
- Same API consent fields

## Workflow for new projects

1. **Assess** — List PII collected, processors, and whether DCMI (Data Controller of Major Importance) applies
2. **Organizational** — Confirm NDPC registration, designate DPO, start DPIA
3. **Legal content** — Draft privacy notice using [reference.md](reference.md)
4. **API** — Consent table + registration validation
5. **Frontend** — Privacy page, cookie banner, signup checkboxes
6. **Mobile** — Mirror consent UX
7. **Docs** — DPIA, DPA templates, breach runbook in `docs/compliance/`
8. **Verify** — Run testing checklist below

## Testing checklist

- Signup blocked without consent (web + mobile)
- API returns 422 without `accept_terms` / `accept_privacy`
- Consent rows persisted with policy version
- Cookie banner gates analytics
- Privacy page shows DPO + NDPC number from config
- Footer links: Terms, Privacy, Cookie Policy, Delete Account

## Templates

- [DPIA outline](templates/dpia-outline.md)
- [Data-sharing agreement outline](templates/data-sharing-agreement-outline.md)
- [Breach notification runbook](templates/breach-notification-runbook.md)
- [Privacy notice reference](reference.md)

## Penalties reminder (for stakeholder comms)

NDPA defaults include fines up to ₦10m or 2% of annual gross revenue. NDPC enforces registration and DPIA hardest — prioritize those organizationally even when shipping code fixes.
