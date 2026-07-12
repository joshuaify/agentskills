# NDPA / NDPC reference

## Key NDPA 2023 concepts

| Term | Meaning |
|------|---------|
| Data Controller | Decides why and how personal data is processed |
| Data Processor | Processes data on behalf of the controller |
| DCMI | Data Controller of Major Importance — mandatory NDPC registration |
| DPIA | Data Protection Impact Assessment — required before high-risk processing (S.28) |
| DPO | Data Protection Officer — contact point for data subjects and NDPC |

## Lawful bases (map to your processing)

| Purpose | Typical basis |
|---------|---------------|
| Account creation, electricity purchase | Performance of contract |
| Transaction records, tax/audit | Legal obligation |
| Fraud prevention, service improvement | Legitimate interest |
| Marketing emails, non-essential analytics | Consent |

## Privacy notice section template

```markdown
## Who we are
[Legal entity name] ("we", "us") operates [product]. We are registered with the
Nigeria Data Protection Commission (NDPC) under registration number [NUMBER].

## Data we collect
- Identity: name, phone, email, username
- Service: meter number, DISCO, address, purchase history
- Payment: transaction references (not full card PAN if tokenized)
- Technical: IP, device, browser, cookies

## Why we process your data
| Purpose | Data | Lawful basis | Retention |
|---------|------|--------------|-----------|
| Provide electricity purchases | Meter, phone, payment | Contract | Account life + 7 years transactions |
| Customer support | Contact, transaction refs | Contract / legitimate interest | 3 years |
| Legal compliance | Transaction records | Legal obligation | 7 years |
| Marketing (if opted in) | Email, phone | Consent | Until withdrawal |

## Who we share with
- Distribution companies (DISCOs) and their aggregators — to vend tokens
- Payment processors (e.g. Monnify, Nomba) — to collect payments
- SMS/email providers — service notifications
We require processors to protect your data under data-processing agreements.

## Your rights
Under the NDPA you may: access, rectify, erase, restrict, object, and port your data.
Contact our DPO to exercise these rights.

## Data Protection Officer
[DPO Name] — [dpo@example.com]

## Cookies
See our Cookie Policy. Non-essential cookies require your consent.

## Data breaches
If a breach affects your rights, we will notify you and the NDPC as required by law.

## Contact
[DPO email] | [support email] | Account deletion: [link]
```

## Retention defaults (adjust per product)

| Data type | Suggested retention |
|-----------|---------------------|
| Active account profile | While account is active |
| Transaction / financial records | 7 years (regulatory) |
| Support tickets | 3 years |
| Marketing consent logs | Life of consent + 1 year |
| Server access logs | 90 days – 1 year |
| Consent audit records | Life of account + 7 years |

## Appconfig keys (Laravel / CMS pattern)

```
dpo_name
dpo_email
ndpc_registration_number
privacy_policy_version
privacy_policy_effective_date
cookie_policy
enableCookieNotification
```

## Consent API fields

```
accept_terms: boolean (required, must be true)
accept_privacy: boolean (required, must be true)
```

Store `privacy_policy_version` from appconfig at consent time for auditability.
