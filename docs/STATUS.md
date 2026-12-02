# Status

Last updated: 2026-12-02.

Production (https://guistoff081.dev) runs `d987c6ca0e6a8e146c0d81acb75d59bdba420735`, the merge of PR #21 (previously `62b8303`, PR #17):

- Full career on the résumé with "Contracted through Atlantis Software Solutions" badges and education.
- Co-founder title at Atlantis, the brand origin on About, and the GuardCenter timeline (customer portal built in-house by Atlantis in 2024, Elisson in the GuardCenter team since early 2025).
- `/projects` in English and Brazilian Portuguese: Atlantis products and proofs of concept (including Reef and Fiscalixo), EcoQuantum (also known as Recarbon) and open source.
- Eight seeded case studies: GuardCenter, CreditCorpBR, ClassePay, RW Interactive, Bora Impactar, CESAR/HP, WTF and SaberPay.
- EN/PT language toggle with flags.
- Corrected ClassePay and CreditCorpBR integrations (#19), Ana Carolina named as Elisson's wife with a link to her LinkedIn (#20), personal WhatsApp on /contact and in the footer (#21).

The production smoke test (`script/smoke-production.sh`) passed after the deploy. CI (lint, tests, system tests, scans and container) was green on the merged commits.

Pending: create the first admin (the owner sets the password), back up storage to the owner's machine, founder photos on the Atlantis landing page.
