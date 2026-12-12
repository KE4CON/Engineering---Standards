#!/usr/bin/env python3
"""
Build the printable PDF of every guide in guides/ from its Markdown source.

    python scripts/build_guides.py          # guides/*.md  ->  guides/*.pdf (Letter, page numbers)

The .md file is the source of truth; the .pdf is generated and never edited by hand.
Needs:  pip install markdown playwright
Browser: on Windows the installed Microsoft Edge (no download needed); elsewhere Playwright's Chromium
(set PLAYWRIGHT_BROWSERS_PATH if it lives somewhere unusual). CHECKLIST_BROWSER=msedge|chrome|chromium
overrides, the same switch the projects' test-checklist builders use.
"""
import glob
import html
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, ".."))
GUIDES = os.path.join(REPO, "guides")

NAVY = "#1F3864"
GOLD = "#C9A227"
MUTED = "#555555"

CSS = f"""
@page {{ size: Letter; margin: 0.7in 0.75in 0.8in 0.75in; }}
body {{ font-family: 'DejaVu Sans', 'Segoe UI', Arial, sans-serif; font-size: 10.5pt; line-height: 1.45;
        color: #111; }}
h1 {{ color: {NAVY}; font-size: 22pt; border-bottom: 3px solid {GOLD}; padding-bottom: 6px; margin: 0 0 4px; }}
h2 {{ color: {NAVY}; font-size: 14.5pt; border-bottom: 1.5px solid {GOLD}; padding-bottom: 3px;
      margin: 20px 0 8px; page-break-after: avoid; }}
h3 {{ color: {NAVY}; font-size: 12pt; margin: 14px 0 6px; page-break-after: avoid; }}
h1 + p em {{ color: {MUTED}; }}
p, li {{ orphans: 3; widows: 3; }}
blockquote {{ margin: 10px 0; padding: 8px 12px; background: #F3F6FB; border-left: 4px solid {NAVY};
              page-break-inside: avoid; }}
blockquote p {{ margin: 4px 0; }}
table {{ border-collapse: collapse; width: 100%; margin: 8px 0 12px; font-size: 9.5pt;
         page-break-inside: avoid; }}
th {{ background: {NAVY}; color: #fff; text-align: left; padding: 5px 7px; }}
td {{ border: 1px solid #C8CFDB; padding: 5px 7px; vertical-align: top; }}
tr:nth-child(even) td {{ background: #F7F8FB; }}
code {{ font-family: 'DejaVu Sans Mono', Consolas, monospace; font-size: 9pt; background: #EEF1F6;
        padding: 0 3px; border-radius: 2px; }}
hr {{ border: 0; border-top: 1px solid #D5DAE3; margin: 16px 0; }}
a {{ color: {NAVY}; }}
"""


def browser_channel():
    choice = os.environ.get("CHECKLIST_BROWSER", "").strip().lower()
    if choice:
        return None if choice == "chromium" else choice
    return "msedge" if sys.platform == "win32" else None


def to_html(md_path):
    import markdown
    text = open(md_path, encoding="utf-8").read()
    body = markdown.markdown(text, extensions=["tables", "sane_lists"])
    title = text.splitlines()[0].lstrip("# ").strip()
    return title, (f"<!doctype html><html><head><meta charset='utf-8'><title>{html.escape(title)}</title>"
                   f"<style>{CSS}</style></head><body>{body}</body></html>")


def main():
    sources = sorted(glob.glob(os.path.join(GUIDES, "*.md")))
    if not sources:
        print("No guides/*.md found.")
        return 1
    from playwright.sync_api import sync_playwright
    if sys.platform != "win32" and os.path.isdir("/opt/pw-browsers"):
        os.environ.setdefault("PLAYWRIGHT_BROWSERS_PATH", "/opt/pw-browsers")
    channel = browser_channel()
    with sync_playwright() as p:
        browser = p.chromium.launch(channel=channel) if channel else p.chromium.launch()
        page = browser.new_page()
        for src in sources:
            title, doc = to_html(src)
            page.set_content(doc, wait_until="load")
            out = os.path.splitext(src)[0] + ".pdf"
            footer = (f"<div style='font-size:8px;width:100%;padding:0 0.75in;color:{MUTED};"
                      "display:flex;justify-content:space-between;font-family:Arial,sans-serif'>"
                      f"<span>{html.escape(title)}</span>"
                      "<span>Page <span class='pageNumber'></span> of <span class='totalPages'></span></span></div>")
            page.pdf(path=out, format="Letter", print_background=True, display_header_footer=True,
                     header_template="<div></div>", footer_template=footer, prefer_css_page_size=True)
            print("wrote", os.path.relpath(out, REPO))
        browser.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
