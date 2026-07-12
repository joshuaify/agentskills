# Data Protection Impact Assessment (DPIA) — Outline

**Project:** [Name]  
**Controller:** [Legal entity]  
**DPO:** [Name / email]  
**Date:** [YYYY-MM-DD]  
**Version:** 1.0  
**NDPA reference:** Section 28

## 1. Description of processing

- **What:** [e.g. electricity token purchases across multiple DISCOs]
- **Why:** [business purpose]
- **How:** [web app, mobile app, API, aggregators]
- **Scale:** [users, transactions/month, DISCOs covered]

## 2. Necessity and proportionality

- Is each data element necessary? [List and justify]
- Can less intrusive alternatives achieve the same goal?

## 3. Categories of data subjects

- Customers (residential, commercial)
- Merchants / agents
- Employees / admins

## 4. Personal data categories

| Category | Examples | Special category? |
|----------|----------|-------------------|
| Identity | Name, phone, email | No |
| Location | Address, state | No |
| Financial | Payment refs, wallet balance | No |
| Service | Meter number, DISCO, token history | No |

## 5. Recipients and transfers

| Recipient | Role | Data shared | Agreement in place? |
|-----------|------|-------------|---------------------|
| DISCO / aggregator | Processor | Meter, name, address, phone | [Y/N] |
| Payment gateway | Processor | Payment, identity | [Y/N] |
| SMS/email vendor | Processor | Phone, email | [Y/N] |

Cross-border transfers: [Yes/No — list jurisdictions]

## 6. Risks to data subjects

| Risk | Likelihood | Severity | Mitigation |
|------|------------|----------|------------|
| Unauthorized access to meter/address data | | | Encryption, access controls |
| Payment data exposure | | | PCI/tokenization, no PAN storage |
| Incorrect token delivery | | | Verification flow, audit logs |
| Data shared without agreement | | | Execute DPAs with all processors |

## 7. Technical and organizational measures

- Encryption in transit (TLS) and at rest
- Role-based access control
- Activity logging
- Consent capture at registration
- Breach notification runbook
- Staff training

## 8. Consultation

- DPO review: [date]
- Stakeholders consulted: [list]

## 9. Decision

- [ ] Processing may proceed with identified mitigations
- [ ] Processing requires NDPC consultation
- [ ] Processing must not proceed until risks reduced

**Approved by:** _______________ **Date:** _______________
