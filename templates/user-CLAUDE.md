<!--
  Claude Code's user-level instructions — applies to EVERY project on this computer.
  Put this file at:  Windows  %USERPROFILE%\.claude\CLAUDE.md   (e.g. C:\Users\jrosp\.claude\CLAUDE.md)
                     macOS / Linux  ~/.claude/CLAUDE.md
  And clone the standard once next to it:
                     git clone https://github.com/KE4CON/Engineering-Standards.git ~/.claude/ke4con-standard
  Update it now and then with:  git -C ~/.claude/ke4con-standard pull
  Windows: "~" works in the import line (confirmed 2026-12-12, Windows 11, Claude Code 2.1.332).
  Check after setup, from an empty folder:
      claude -p "Which KE4CON Engineering Standard version are you following, and what is rule P1?"
  This file applies on THIS computer only; cloud sessions rely on each project's standards/ copy.
-->

# KE4CON — how I work (all projects)

I follow the **KE4CON Engineering Standard** in every project, new or old:

@~/.claude/ke4con-standard/ESSENTIALS.md

The full documents (`~/.claude/ke4con-standard/*.md`) give the reasons and details; read the relevant one
when the task calls for it.

- If the project has a `standards/` folder, that copy (its version) is the one to follow.
- If it does not, follow the copy above, and offer to adopt the standard in the project
  (`~/.claude/ke4con-standard/ADOPTION.md`) — do not adopt it without asking.
- For C# / .NET / Avalonia projects also follow `~/.claude/ke4con-standard/STACK-DOTNET.md`.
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
