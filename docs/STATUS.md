# Status

Last updated: 2026-12-02.

Production (https://guistoff081.dev) runs `d6d2284d2969d5e47c5bafb09ef3daa6565edb49`, the merge of PR #23 (previously `d987c6c`, PR #21):

- Full career on the résumé with "Contracted through Atlantis Software Solutions" badges and education.
- Co-founder title at Atlantis, the brand origin on About, and the GuardCenter timeline (customer portal built in-house by Atlantis in 2024, Elisson in the GuardCenter team since early 2025).
- `/projects` in English and Brazilian Portuguese: Atlantis products and proofs of concept (including Reef and Fiscalixo), EcoQuantum (also known as Recarbon) and open source.
- Eight seeded case studies: GuardCenter, CreditCorpBR, ClassePay, RW Interactive, Bora Impactar, CESAR/HP, WTF and SaberPay.
- EN/PT language toggle with flags.
- Corrected ClassePay and CreditCorpBR integrations (#19), Ana Carolina named as Elisson's wife with a link to her LinkedIn (#20), personal WhatsApp on /contact and in the footer (#21).
- Search and agent discovery pilot (#23, opened by Codex): the profile's structured data adds job title, core tools and the Atlantis affiliation; About links to the résumé, cases and contact; an experimental `/llms.txt` lists the public pages.

The production smoke test (`script/smoke-production.sh`) passed after the deploy. CI (lint, tests, system tests, scans and container) was green on the merged commits.

Pending: create the first admin (the owner sets the password), back up storage to the owner's machine. The founder photos are live on the Atlantis landing page.
