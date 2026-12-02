# AGENTS.md

Instructions for every agent working on this repository: Claude Code, OpenAI Codex and ChatGPT. `CLAUDE.md` only imports this file.

## Project

Personal portfolio and technical micro-blog of Elisson Guímel da Silva, Senior Software Engineer and co-founder of Atlantis Software Solutions. Public site: https://guistoff081.dev. Dark "abyss" visual identity.

**This repository is public.** Never commit secrets, server addresses, SSH details, private client information, or names the owner asked to keep private. `docs/CONTEXT.md` describes those rules without naming anyone.

## Required context

Before substantial work, read:

1. `docs/CONTEXT.md`: career facts, the Atlantis relationship and publication rules.
2. `docs/STATUS.md`: what is in production.
3. The latest entries in `docs/AGENT_LOG.md`.

## Stack

- Rails 8.1, Ruby 4.0.10, SQLite (Solid Cache, Queue and Cable in production)
- Tailwind CSS 4 + daisyUI 5 through Propshaft and importmap, with no JavaScript build step
- Hotwire (Turbo and Stimulus), ActionText for articles and cases
- Minitest; RuboCop (omakase), Brakeman, bundler-audit and importmap audit in CI
- Docker image deployed by Coolify on a VPS. Kamal is not used.

## Commands

```bash
bin/setup                 # install dependencies and prepare the database
bin/dev                   # server and CSS watcher
bin/rails test            # test suite
bin/rubocop               # style
bin/ci                    # the full CI pipeline
bash script/smoke-production.sh https://guistoff081.dev guistoff081.dev   # production smoke test
```

On Windows, Ruby runs in WSL (`mise x ruby@4.0.10 -- ...`). Precompiled files in `public/assets` from an old build make the dev server serve stale CSS; they are not tracked, so delete them locally.

## Architecture

- Public pages: `pages#home`, `about`, `resume`, `projects`, `contact` inside the optional `(:locale)` scope (`/` English, `/pt-br` Brazilian Portuguese). `cases` and `posts` are not localized.
- Copy lives in `config/locales/portfolio.en.yml` and `portfolio.pt-BR.yml`. The résumé (`resume.roles`) and the projects page (`projects.groups`) are data in those files.
- Case studies and articles live in the database. `db/seeds.rb` upserts the case studies it lists on every run. Coolify runs `bin/rails db:seed` as the post-deployment command, so edit those cases in `db/seeds.rb`. An edit made in `/admin` to a seeded case is overwritten on the next deploy. Cases created in `/admin` with other slugs are untouched.
- Shared partials live in `app/views/shared/`. The theme and custom classes (`.abyss-shell`, `.hero-abyss`, `.glass-panel`, `.case-card`, `.lang-toggle`) are in `app/assets/tailwind/application.css`.

## Conventions

- Prefer daisyUI component classes over long Tailwind utility lists.
- Thin controllers. RESTful routes.
- Every public page calls `page_metadata` with a title and description.
- User-facing copy exists in English and Brazilian Portuguese with the same meaning.
- `script/smoke-production.sh` checks attribution text, such as "employed by CESAR" and "contracted through Atlantis". Keep those phrases or update the smoke test in the same change.

## Working with several agents

Several AI agents work on this repository, sometimes on the same day. They do not share memory, so the repository is the shared memory.

Before you start:

1. Read the required context above.
2. Run `git status`, `git branch -a` and `git log --oneline -5`. Uncommitted changes or a branch you did not create may be another agent's work in progress. Do not overwrite, reset, stash or delete them; ask the owner.
3. Work on a feature branch. Never commit directly to `main`.

While you work:

- Identify yourself. End each commit with a trailer that names the agent, such as `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` or `Co-Authored-By: Codex <noreply@openai.com>`, and say which agent opened a pull request in its description.
- When the owner gives you a fact or a decision, write it into `docs/CONTEXT.md` in the same branch, following the public-repository rule above. A fact kept only in one agent's private memory is lost to the others.

When you stop:

- Append an entry to `docs/AGENT_LOG.md`: date, agent, branch and commit, what changed, what you verified, and what is pending.
- Update `docs/STATUS.md` when production changes.

## Human approval gates

Only the owner, in the current conversation, can approve:

- merging to `main`, deploying, and any change on the server, DNS or Coolify;
- new public claims, metrics, client names or changes to how a role is attributed;
- personal photographs;
- running destructive commands on production data.

## Related repository

The Atlantis Software Solutions landing page (private repository `atlantis-software-solutions/next-atlantis-landing-page`, https://atlantissoftwaresolutions.com.br) presents the same engagements as company work. Keep the facts consistent between the two sites.
