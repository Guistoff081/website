# Elisson Guímel’s portfolio

Personal portfolio and technical microblog. Rails 8.1, Ruby 4.0.10, Hotwire, Tailwind and daisyUI. SQLite backs the public content and private editor.

## Local development

```bash
bin/setup
bin/dev
```

The public profile is available in English and Brazilian Portuguese at `/pt-br`. Case studies and articles use their original editorial language. The public site has a résumé with a print/PDF view, individual cases, and a topic-filtered article archive. The case studies listed in `db/seeds.rb` are upserted by `bin/rails db:seed`, which Coolify runs after every deployment. Edit those cases in `db/seeds.rb`: admin edits to them are overwritten on the next deploy. Cases with other slugs are left untouched.

Create the first administrator with `bin/rails portfolio:admin` in an interactive terminal, then open `/admin`. Use ActionText in the admin to edit existing content and create new articles. A blank publication date keeps an article private. A future date schedules it. Publishing exposes the stable slug in the archive and sitemap.

```bash
bin/rails db:test:prepare test
bin/rubocop
bin/brakeman --no-pager
bin/bundler-audit
bin/importmap audit
```

## Production

The default canonical site is `https://guistoff081.dev`. Set `PORTFOLIO_CANONICAL_HOST` to the public hostname chosen for release, such as `portfolio.atlantissoftwaresolutions.com.br` when using the existing company domain. Enter a hostname without a scheme or path. The setting controls public URLs, canonical tags, robots and the sitemap. The Docker image is suitable for a TLS-terminating reverse proxy such as Coolify. Whether the portfolio shares the AtlantiSSS VPS depends on the available capacity and isolation of the two apps.

1. Build the repository Dockerfile. Route proxy traffic to port `80` and use `GET /up` as the health check. Keep the container port private to the proxy.
2. Mount persistent storage at `/rails/storage` for the SQLite databases and uploads. The volume must be writable by UID/GID `1000`. Set `SECRET_KEY_BASE` to a generated secret in the hosting panel. Use `PORTFOLIO_HOST` to allow a different staging hostname and restrict access to that environment at the proxy.
3. Start the application. The entrypoint prepares the databases. Configure `bin/rails db:seed` as the post-deployment command so the seeded case studies stay in sync.
4. Create or rotate the admin from an interactive container terminal using `bin/rails portfolio:admin`. This invalidates that user’s existing sessions. A migration retires the development password if it was present from the original seed.
5. Route the canonical domain over HTTPS. Verify `/up`, `/`, `/cases`, a seeded case, `/posts`, `/resume`, and `/sitemap.xml`. Confirm login, publishing, draft privacy, résumé printing, and keyboard navigation. Use the same verification in staging before a release.

The production container starts the Solid Queue supervisor with Puma so it processes email and Active Storage jobs. Set `SOLID_QUEUE_IN_PUMA=false` only when running a separate worker with `bin/jobs` against the same databases and uploads. Use a single web instance with the SQLite volume.

After deploying, run the HTTP smoke test with the chosen hostname. HTTPS mode checks the public proxy, the bilingual pages, canonical metadata, a stylesheet, the sitemap and admin redirection.

```bash
bash script/smoke-production.sh https://portfolio.atlantissoftwaresolutions.com.br
```

For a staging URL with a different canonical hostname, pass the staging hostname and production hostname as the second and third arguments. Run it from a machine that can reach the protected staging proxy.

Password reset email is enabled if `PORTFOLIO_SMTP_HOST` is set. Configure `PORTFOLIO_SMTP_PORT` (defaults to `587`), `PORTFOLIO_SMTP_USERNAME`, `PORTFOLIO_SMTP_PASSWORD`, and a verified `PORTFOLIO_MAIL_FROM` in the hosting panel. An operator can always rotate the password via the interactive task.

Before replacing a production image, record its immutable tag and take a consistent backup of the SQLite databases and uploads. The [storage recovery guide](docs/storage-recovery.md) covers backup and restore into a fresh volume. CI rehearses recovery with a database record and its matching upload. For Kamal, set the actual deployment host and registry in `config/deploy.yml` before invoking it.
