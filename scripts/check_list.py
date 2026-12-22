#!/usr/bin/env python3
"""Check the format, order and uniqueness of the list entries in README.md."""
import re
import sys
from pathlib import Path

ENTRY = re.compile(r"^- \[(?P<name>[^\]]+)\]\((?P<url>https://[^)\s]+)\) - [A-Z0-9`].*\.$")
SKIP = {"Contents", "Contributing", "License"}


def check(text):
    errors, urls, section, previous, fenced = [], set(), "", "", False
    for number, line in enumerate(text.splitlines(), 1):
        if line.startswith("```"):
            fenced = not fenced
        if fenced:
            continue
        if line.startswith("##"):
            section, previous = line.lstrip("# "), ""
        elif line.startswith("- ") and section not in SKIP:
            match = ENTRY.match(line)
            if not match:
                errors.append(f"{number}: expected '- [Name](https://url) - Description.'")
                continue
            name, url = match["name"].lower(), match["url"].rstrip("/")
            if url in urls:
                errors.append(f"{number}: duplicate link {url}")
            if name < previous:
                errors.append(f"{number}: '{match['name']}' is out of alphabetical order")
            urls.add(url)
            previous = name
    return errors


if __name__ == "__main__":
    readme = Path(__file__).resolve().parent.parent / "README.md"
    problems = check(readme.read_text(encoding="utf-8"))
    for problem in problems:
        print(f"README.md:{problem}")
    sys.exit(1 if problems else 0)
