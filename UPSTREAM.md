# Upstream

This repository is the JOSH (Journal of Open Source Hardware) fork of
[openjournals/buffy](https://github.com/openjournals/buffy), the editorial bot
of the Journal of Open Source Software. JOSH is an independent initiative, not
affiliated with Open Journals. Buffy is distributed under the MIT licence; see
[LICENSE](LICENSE).

- Upstream: `https://github.com/openjournals/buffy.git`
- Forked at: `99787a1ca9a46d6c3d7bf5f6660340585a656634` (2026-11-20)

## JOSH changes

Code change (candidate for an upstream pull request):

- `app/lib/paper_file.rb`: reads the paper's front matter allowing `Date` and
  `Time`, so an unquoted `date: 2022-06-29` no longer hides the bibliography
  entry; and a missing bibliography is reported instead of raising
  `Errno::EISDIR` in the reference check. Specs in `spec/paper_file_spec.rb`.

JOSH also adds:

| File | Purpose |
|---|---|
| `config/settings-production.yml` | JOSH bot configuration: `josh-journal/editorial-board` as editors team, hardware review commands, draft PDFs via `josh-journal/josh-papers` |
| `Dockerfile`, `.dockerignore`, `docker-compose.yml`, `.env.example` | Container image and local development stack |
| `.github/workflows/image.yml` | Publishes `ghcr.io/josh-journal/buffy:main` |
| `ROADMAP_JOSH_BUFFY.md`, `UPSTREAM.md` | Notes for JOSH maintainers |

Message templates (welcome, reviewer checklist, goodbye…) are not here: the bot
reads them from `.buffy/templates` in
[josh-reviews](https://github.com/josh-journal/josh-reviews).

In production the image runs as the `buffy` and `buffy-worker` services of the
`josh` stack (`compose.portainer.production.yaml` in
[josh-journal/josh](https://github.com/josh-journal/josh)).

## Syncing with upstream

```sh
git fetch upstream
git merge upstream/main     # conflicts are only expected in the files above
docker build -t josh-buffy:test .
docker run --rm josh-buffy:test bundle exec rspec spec
git push                    # the Image workflow publishes the new image
```

Then update the stack in Portainer with **Re-pull image** enabled, and update
the commit recorded above.
