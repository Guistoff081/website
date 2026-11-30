# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Personal portfolio + micro-blog for a Senior Fullstack Engineer. Content-driven site with case studies, about/resume pages, and a planned blog section. Dark "abyss" cyberpunk aesthetic.

## Stack

- **Rails 8.1.4.1**, **Ruby 4.0.10**
- **TailwindCSS 4** + **daisyUI 5** (no JS build tools, Propshaft asset pipeline)
- **Hotwire**: Turbo + Stimulus via import maps
- **Database**: SQLite3 (with Solid Cache, Solid Queue, Solid Cable for production)
- **Testing**: Minitest
- **Deployment**: Docker + Kamal

## Commands

```bash
bin/setup              # First-time setup (install deps, prepare DB, clean logs)
bin/dev                # Start dev server + CSS watcher (Foreman)
bin/rails server       # Web server only (port 3000)
bin/rails test         # Run test suite
bin/rails test test/models/post_test.rb          # Single test file
bin/rails test test/models/post_test.rb:14       # Single test by line
bin/ci                 # Full CI pipeline (setup, rubocop, audits, brakeman, tests)
bin/rubocop            # Ruby style linting (omakase)
bin/brakeman           # Security static analysis
bin/bundler-audit      # Gem vulnerability audit
bin/importmap audit    # JS dependency audit
```

## Architecture

Standard Rails MVC. Controllers are thin; complex logic goes into service objects. Shared view components live in `app/views/shared/` (navbar, footer, CTA, section_header).

**Routes** (`config/routes.rb`):
- `/` → `pages#home`
- `/about`, `/resume`, `/contact` → `pages#<action>`
- `/cases` → `case_studies#index`

**CSS/Theme**: Custom "guistoff" daisyUI theme defined in `app/assets/tailwind/application.css`. Dark color scheme with cyan primary (`#00e5ff`), lime secondary (`#7cff6b`), orange accent (`#ff5e2b`). Custom CSS classes (`.abyss-shell`, `.hero-abyss`, `.glass-panel`, `.case-card`, `.brand-wave`, etc.) are all defined in that same file.

**Fonts**: Space Grotesk (headings), Manrope (body), JetBrains Mono (code/decorative).

## Conventions

- Prefer daisyUI component classes over raw Tailwind utilities to avoid class pollution
- Models: singular CamelCase. Controllers: plural CamelCase
- Routes: RESTful when possible
- Blog content uses ActionText (`rich_text`); tags as array/string
- SEO title format: `"Name — description | portfolio"`; meta description on every page
- Generate content in both EN and PT when applicable
- Responses and code should be professional, concise, and actionable — prefer code snippets and diffs over prose
