#!/usr/bin/env python3
"""Check the format, order, topics and uniqueness of the list entries in README.md."""
import re
import sys
from pathlib import Path

ENTRY = re.compile(r"^- \[(?P<name>[^\]]+)\]\((?P<url>https://[^)\s]+)\) - [A-Z0-9`].*\.$")
SKIP = {"Contents", "Contributing", "License"}

# Community projects are grouped by topic, in tables.
COMMUNITY = "Community projects"
ROW = re.compile(
    r"^\| \*\*\[(?P<name>[^\]]+)\]\((?P<url>https://[^)\s]+)\)\*\*"
    r" \| \[(?P<author>[^\]]+)\]\((?P<profile>https://[^)\s]+)\)"
    r" \| (?:📦|💻) [A-Z0-9`](?:[^|]|\\\|)*\. \|$"
)
ROW_FORMAT = "| **[name](https://url)** | [@author](https://profile) | 📦 or 💻 Description. |"
TABLE_HEAD = {"| Project | Author | What it does |", "|---|---|---|"}
BROWSE = "**Browse:** "
OWNER = re.compile(r"https://github\.com/([^/]+)/")


def anchor(title, seen):
    """The anchor GitHub gives a heading, numbered when the title repeats."""
    slug = re.sub(r"[^\w\- ]", "", title.lower()).replace(" ", "-")
    count = seen.get(slug, 0)
    seen[slug] = count + 1
    return f"{slug}-{count}" if count else slug


def check(text):
    errors, urls, section, previous, fenced = [], set(), "", "", False
    community, topics, anchors, browse, browse_line = False, [], {}, "", 0
    for number, line in enumerate(text.splitlines(), 1):
        if line.startswith("```"):
            fenced = not fenced
        if fenced:
            continue
        if line.startswith("#"):
            section, previous = line.lstrip("# "), ""
            slug = anchor(section, anchors)
            if line.startswith("## "):
                community = section == COMMUNITY
            elif community:
                if topics and section.lower() < topics[-1][0].lower():
                    errors.append(f"{number}: topic '{section}' is out of alphabetical order")
                topics.append((section, slug, number))
            continue
        if community and line.startswith(BROWSE):
            browse, browse_line = line, number
        if community and line in TABLE_HEAD:
            continue
        if community and line.startswith(("|", "- ")):
            match, expected = ROW.match(line), ROW_FORMAT
            if not topics:
                errors.append(f"{number}: community projects go under a topic")
        elif line.startswith("- ") and section not in SKIP:
            match, expected = ENTRY.match(line), "- [Name](https://url) - Description."
        else:
            continue
        if not match:
            errors.append(f"{number}: expected '{expected}'")
            continue
        name, url = match["name"].lower(), match["url"].rstrip("/")
        owner = OWNER.match(url) if "author" in match.groupdict() else None
        if owner:
            author = f"[@{owner[1]}](https://github.com/{owner[1]})"
            if f"[{match['author']}]({match['profile']})" != author:
                errors.append(f"{number}: expected the author '{author}'")
        if url in urls:
            errors.append(f"{number}: duplicate link {url}")
        if name < previous:
            errors.append(f"{number}: '{match['name']}' is out of alphabetical order")
        urls.add(url)
        previous = name
    expected = BROWSE + " · ".join(f"[{title}](#{slug})" for title, slug, _ in topics)
    if topics and browse != expected:
        errors.append(f"{browse_line or topics[0][2]}: expected '{expected}'")
    return errors


if __name__ == "__main__":
    readme = Path(__file__).resolve().parent.parent / "README.md"
    problems = check(readme.read_text(encoding="utf-8"))
    for problem in problems:
        print(f"README.md:{problem}")
    sys.exit(1 if problems else 0)
