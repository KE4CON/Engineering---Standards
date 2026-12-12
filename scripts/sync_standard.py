#!/usr/bin/env python3
"""
Copy the KE4CON Engineering Standard into a project's standards/ folder.

Usage (from anywhere):
    python <this-repo>/scripts/sync_standard.py <project-root> [--no-dotnet]

Writes <project-root>/standards/ with the standard's documents, VERSION, and a README saying the folder
is a copy that must not be edited. Existing files in standards/ that are no longer part of the standard
are removed. Pure standard library; safe to re-run.
"""
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, ".."))
DOCS = ["ESSENTIALS.md", "PRINCIPLES.md", "QA.md", "AUDIT-TRAIL.md", "WORKFLOW.md", "DOCUMENTATION.md",
        "DISTRIBUTION.md", "ADOPTION.md", "CHANGELOG.md", "VERSION"]
DOTNET = ["STACK-DOTNET.md"]


def main(argv):
    if len(argv) < 2 or argv[1] in ("-h", "--help"):
        print(__doc__.strip())
        return 0 if len(argv) >= 2 else 2
    project = os.path.abspath(argv[1])
    if not os.path.isdir(project):
        print(f"Not a folder: {project}")
        return 2
    files = DOCS + ([] if "--no-dotnet" in argv else DOTNET)
    version = open(os.path.join(REPO, "VERSION"), encoding="utf-8").read().strip()
    dest = os.path.join(project, "standards")
    os.makedirs(dest, exist_ok=True)
    keep = set(files) | {"README.md"}
    for name in os.listdir(dest):
        if name not in keep:
            path = os.path.join(dest, name)
            if os.path.isfile(path):
                os.remove(path)
                print(f"removed  standards/{name}")
    for name in files:
        shutil.copyfile(os.path.join(REPO, name), os.path.join(dest, name))
        print(f"copied   standards/{name}")
    with open(os.path.join(dest, "README.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write(
            "# KE4CON Engineering Standard — local copy\n\n"
            f"Version **{version}**, copied by `sync_standard.py`. **Do not edit these files here**: change the\n"
            "standard at github.com/KE4CON/Engineering-Standards (by pull request), then re-run\n"
            "`python <standard-repo>/scripts/sync_standard.py .` from this project's root.\n")
    print(f"\nstandards/ is now version {version}. Commit it with a message like:\n"
          f"  Standards: sync KE4CON Engineering Standard {version}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
