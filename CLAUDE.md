# KE4CON Engineering Standard — rules for maintaining this repository

This repository IS the standard: the single source of truth for how every KE4CON project is engineered,
tested, recorded and documented. It contains no project code.

## Rules
- **The standard applies to itself.** PRINCIPLES.md, AUDIT-TRAIL.md and WORKFLOW.md govern work here too.
- **Change only by pull request**, one topic per PR, with:
  - a version bump in `VERSION` and in the "Version" line of README.md and each document's subtitle
    (patch = wording; minor = new rule or method; major = a rule changed or removed);
  - a CHANGELOG.md entry: version, date, what changed, **why**, and the PR number.
- **General rules only.** Nothing specific to one project. A rule may cite the project and date it was
  learned on (that is its evidence), but must be written so it applies anywhere.
- **Every rule says what, why and how.** A rule without its reason gets re-debated; keep the reason.
- **Never weaken a rule silently.** Removing or relaxing one is a major version with the reason recorded.
- **Plain language.** Follow DOCUMENTATION.md's voice: short sentences, define acronyms on first use,
  American spelling.
- **Templates and the sync script stay in step** with the documents they reference.
- **Keep the project register in ADOPTION.md current** whenever a project adopts or re-syncs.
- After editing, check each changed file's size and both its ends (PRINCIPLES.md, P11).

## Layout
- `README.md` — overview, versioning, how the standard reaches projects.
- `ESSENTIALS.md` — the one-page summary projects import. **Keep it in step** with every rule change.
- `PRINCIPLES.md`, `QA.md`, `AUDIT-TRAIL.md`, `WORKFLOW.md`, `DOCUMENTATION.md`, `STACK-DOTNET.md`,
  `ADOPTION.md` — the standard.
- `VERSION` — the current version, one line (read by projects' CI check).
- `templates/` — drop-in files for adopting projects and for the user-level Claude file.
- `scripts/sync_standard.py` — copies the standard into a project's `standards/` folder.
- `guides/*.md` → `guides/*.pdf` — printable how-to guides for Jim. The `.md` is the source; rebuild the
  PDF with `python scripts/build_guides.py` in the same PR as any change, and commit both. Keep each guide
  in step with the documents it describes (e.g. ADOPTION.md "How the standard grows").
- `CHANGELOG.md` — history of the standard.
