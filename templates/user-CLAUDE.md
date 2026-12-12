<!--
  Claude Code's user-level instructions — applies to EVERY project on this computer.
  Put this file at:  Windows  %USERPROFILE%\.claude\CLAUDE.md   (e.g. C:\Users\jrosp\.claude\CLAUDE.md)
                     macOS / Linux  ~/.claude/CLAUDE.md
  Easiest: run the setup script once per computer (WORKFLOW.md, "Keeping every computer on the current
  standard") - it downloads the standard, writes this file and adds a start-up hook that keeps the
  standard current at the start of every Claude Code session.
  Windows: "~" works in the import line (confirmed 2026-12-12, Windows 11, Claude Code 2.1.332).
  Check after setup, from your home folder (not a new empty folder - see below):
      claude -p "Which KE4CON Engineering Standard version are you following? One line."
  In the Claude desktop app: a new LOCAL session, ask the same question.
  This file applies on THIS computer only; cloud sessions rely on each project's standards/ copy.
-->

# KE4CON — how I work (all projects)

I follow the **KE4CON Engineering Standard** in every project, new or old:

@~/.claude/ke4con-standard/ESSENTIALS.md

The full documents (`~/.claude/ke4con-standard/*.md`) give the reasons and details; read the relevant one
when the task calls for it.

- If the project has a `standards/` folder, that copy (its version) is the one to follow.
- If it does not, follow the copy above. Offer to adopt the standard ONLY when the folder is a real
  project - a git repository with code or documents in it - never for an empty, scratch or test folder,
  a home folder, or a folder of downloads (~/.claude/ke4con-standard/ADOPTION.md). Never adopt it
  without asking.
- For C# / .NET / Avalonia projects also follow `~/.claude/ke4con-standard/STACK-DOTNET.md`.
- For releases and code signing follow ~/.claude/ke4con-standard/DISTRIBUTION.md.
- For documents, use the house style (Look B) in ~/.claude/ke4con-standard/DOCUMENTATION.md.
- The project's own CLAUDE.md adds project-specific rules; where it is stricter, it wins.

## Private — this computer only (never commit this section anywhere)

<!--
  Details that must not be in any repository or in the public standard: code-signing account names,
  endpoints, certificate profiles, the folder of the shared signing scripts, local paths to tools.
  DISTRIBUTION.md in the standard names only the KINDS of settings; the values go here.
-->
- Code signing (Windows): endpoint …, account …, certificate profile …, shared signer folder ….
- Code signing (macOS): team/identity notes ….
- Other machine-specific notes: ….
