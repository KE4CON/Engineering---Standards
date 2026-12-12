# Adopting the Standard

*KE4CON Engineering Standard v1.0.0 — how a project comes under the standard, and where every project stands.*

> **In a nutshell.** Each project adopts the standard in one pull request: copy the standard in, add the
> CLAUDE.md section, start the changelog and findings ledger, add the CI checks, and write a short
> adoption audit of what still falls short. Nothing is rewritten just because it is old — gaps are
> recorded and closed one at a time.

---

## Adoption tiers

| Tier | For | Adopts |
|---|---|---|
| **Full** | Code projects that ship software | Everything: PRINCIPLES, QA, AUDIT-TRAIL, WORKFLOW, DOCUMENTATION, and the stack file (STACK-DOTNET.md for .NET projects). |
| **Light** | Document, reference and planning repositories | PRINCIPLES (P2, P3, P5, P11, P12, P13, P16), AUDIT-TRAIL (changelog, decision records, commits/PRs), DOCUMENTATION, WORKFLOW §3 and §7. No code QA. |
| **None** | Forks of other people's projects, archived repositories, practice repositories | Nothing. Listed here so the choice is on record. |

## The adoption pull request (one per project)

1. **Adoption audit first.** Compare the project with each document here and write the gaps into
   `docs/internal/audit/FINDINGS.md` as an entry headed "Adoption audit — KE4CON Engineering Standard
   v1.x", one ☐ line per gap. Do not fix everything in this PR; fix what is quick and safe, record the rest.
2. **Copy the standard in.** From the project root:
   `python <path-to>/Engineering---Standards/scripts/sync_standard.py .`
   This writes `standards/` (the documents, stamped with the version). Never edit files in `standards/`.
3. **CLAUDE.md.** Add the section from `templates/CLAUDE-section.md` near the top. Then remove from the
   project's CLAUDE.md anything that now duplicates the standard, keeping only what is unique to the
   project (its scope decision, layers, phases, Verified/Unverified lists, decisions, packages).
4. **Audit trail files.** Add `docs/CHANGELOG.md` (from `templates/CHANGELOG.md`, starting with a summary
   of the project's history so far) and `docs/internal/audit/FINDINGS.md` (from
   `templates/FINDINGS-LEDGER.md`, with the project's audit hooks filled in).
5. **CI.** Add `templates/standard-check.yml` to `.github/workflows/`. Full-tier projects also get the
   docs drift guard job and the three-OS build-and-test job if they lack them.
6. **Repository hygiene.** `.gitattributes` from the template; `.gitignore` covers settings, secrets and any
   real device data.
7. **Register.** Update the project's row in the table below (in a PR to this repository).

## Keeping a project current

- Re-run `sync_standard.py` when the standard's version changes; the CI check warns when it is behind.
- A **minor** version: read the CHANGELOG entry and apply the new rule going forward.
- A **major** version: re-run the adoption audit against the changed rules.
- A project may add rules; it may not weaken one. If a rule truly cannot apply, record that as a decision
  in the project's CLAUDE.md with the reason.

## Project register

| Project | Visibility | Tier | Status | Notes |
|---|---|---|---|---|
| IcomRigControl | public | Full | ☐ To adopt | Source of most rules. Already follows nearly all of them; adoption is mostly referencing the standard. |
| SdsStudio | private | Full | ☐ To adopt — first (trial) | Follows the 2026-10 version of the rules; needs changelog, findings ledger, drift guard, SerialIo collection. |
| FieldCommand-IMS | public | Full | ☐ To adopt | |
| OpenTrack | public | Full | ☐ To adopt | Its Installation and Programming Guides are the house models. |
| APRS-Command | public | Full | ☐ To adopt | Its User Manual is the depth benchmark; has transmit-safety gates (P8). |
| ActivationPlanner | public | Full | ☐ To adopt | |
| Kestrel | private | Full | ☐ To adopt | |
| WoodstockWx | private | Full | ☐ To adopt | |
| AI-Server | private | Full | ☐ To adopt | |
| ESV-IDSS-Briefing | private | Full | ☐ To adopt | |
| HSEEP-Exercise-Planner | private | Full | ☐ To adopt | |
| EMS-Guidelines | private | Light | ☐ To adopt | Document repository. |
| ke4con-44net-technical-library | public | Light | ☐ To adopt | Reference library. |
| IPEMA-IMT-ICS | private | Light | ☐ To adopt | |
| T41 | public (fork) | None | — | Fork of another project. |
| CrossPlatformAPRS | public (archived) | None | — | Archived; superseded by APRS-Command. |
| Learning-VS-Code-and-C-sharp | private | None | — | Practice repository. |
| Engineering---Standards | public | — | — | This repository. |

Tiers for the projects not yet examined are provisional; each adoption audit confirms or changes them.
