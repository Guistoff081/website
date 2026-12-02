# Status

Last updated: 2026-12-02.

Production (https://guistoff081.dev) runs `4366beb8c32e42e86312ebf1be6ed23efa11aa2e`, the merge of PR #16:

- Full career on the résumé with "Contracted through Atlantis Software Solutions" badges and education.
- `/projects` in English and Brazilian Portuguese: Atlantis products, EcoQuantum and open source.
- Eight seeded case studies: GuardCenter, CreditCorpBR, ClassePay, RW Interactive, Bora Impactar, CESAR/HP, WTF and SaberPay.
- EN/PT language toggle with flags.

The production smoke test (`script/smoke-production.sh`) passed after the deploy. CI (lint, tests, system tests, scans and container) was green on the merged commits.

Pending: create the first admin (the owner sets the password), back up storage to the owner's machine, founder photos on the Atlantis landing page.
