# Portfolio context

Facts approved by the owner for this portfolio, and the rules for publishing them. This repository is public: everything here is either already public on the sites or a rule written without naming the people or companies it protects. Last updated: 2026-12-02.

## Who

Elisson Guímel da Silva, Senior Software Engineer, based in Recife, Brazil. Co-founder, principal software engineer and tech lead of Atlantis Software Solutions. Stack focus: Ruby on Rails, TypeScript, cloud and DevSecOps, applied agentic AI.

Atlantis co-founder: Ana Carolina Torchia, CFO, Elisson's wife. She runs finance, contracts, legal matters and the company's organization. Earlier she managed the team's first projects (Reef, Recarbon, Fiscalixo) and acted as product owner for GuardCenter's customer portal. Her LinkedIn (https://www.linkedin.com/in/ana-carolina-torchia/) is linked from her name on About.

Brand origin: Atlantis comes from the founders' two passions, the ocean and nature, and antiquity, myths and relics. That is why the first projects focused on the environment.

## Employment model

Engagements contracted through the Atlantis CNPJ show the "Contracted through Atlantis Software Solutions" badge on the résumé and say so in the case study:

- GuardCenter: tech lead and senior engineer, contracted through Atlantis since November 2024. The engagement started in 2024 with the customer portal, built in-house by Atlantis with Ana Carolina as product owner; Elisson joined the GuardCenter team in early 2025.
- RW Interactive (2025–2026), Roadmapps · Bora Impactar (2024–2025), ClassePay, now NovoSaque (2024), Nobe Sistemas (2023–2024), CreditCorpBR (2022–2023).

Direct employment (CLT), never shown as Atlantis work:

- CESAR, on HP research and development (2024). The case study must keep "employed by CESAR".
- WTF Tecnologia (2024).
- GuardCenter internship and junior role (2020–2022).

EcoQuantum and Recarbon are the same body of work, built inside CESAR during Elisson's CLT period. The portfolio lists EcoQuantum (also known as Recarbon) on the projects page, and Reef and Fiscalixo among the Atlantis projects. The landing page presents Recarbon among Atlantis's first projects in Ana Carolina's bio.

## Atlantis products

SaberPay (multi-tenant financial management for small private schools), Step (biometric attendance with a Raspberry Pi bridge) and EduFin. They were built for a pilot school. Refer to it as "a pilot school" unless the owner approves naming schools.

## Public contact

Email, LinkedIn, GitHub and WhatsApp (+55 81 98572-4594, Elisson's personal number, published at his request on 2026-12-02). The contact page and the footer link to `https://wa.me/5581985724594` with a greeting in the current language (`whatsapp_url`).

## Publication rules

- Do not invent clients, metrics, testimonials or outcomes. Use only figures already published: 45% → 98% test coverage at CreditCorpBR and 150,000+ monthly transactions at ClassePay.
- RW Interactive incident: describe it generically. Do not name the affected client and do not describe the attack vector.
- Do not name colleagues, professors, commercial partners or contractors.
- Elisson and Ana Carolina are married; the owner asked (2026-12-02) to say so on both sites ("my wife" on About and on the Atlantis résumé role). Do not mention any other family member.
- Do not publish personal photographs without the owner's approval.
- Any new public claim or change in how a role is attributed needs the owner's approval before it is merged.

## Production

Coolify on a VPS builds the Dockerfile from `main` (HEAD, manual deploy) and runs `bin/rails db:seed` after each deployment. Server access details stay with the owner. The Atlantis landing repository documents the SSH fallback used when the Coolify panel does not load.
