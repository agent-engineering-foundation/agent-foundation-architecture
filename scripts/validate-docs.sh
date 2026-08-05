#!/usr/bin/env sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

python3 - <<'PY'
from __future__ import annotations

import os
import re
import sys
from pathlib import Path
from urllib.parse import unquote

ROOT = Path.cwd()
EXCLUDED_DIRECTORIES = {
    ".git",
    ".history",
    ".mypy_cache",
    ".pytest_cache",
    ".ruff_cache",
    ".venv",
    "__pycache__",
    "data",
    "node_modules",
}
LINK_PATTERN = re.compile(r"!?\[[^]]*\]\(([^)]+)\)")
SCHEME_PATTERN = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")
MERMAID_START_PATTERN = re.compile(
    r"^(?:flowchart|graph|sequenceDiagram|classDiagram|stateDiagram(?:-v2)?|"
    r"erDiagram|journey|gantt|pie|mindmap|timeline|quadrantChart|gitGraph)\b"
)
FENCE = chr(96) * 3


def markdown_files() -> list[Path]:
    files: list[Path] = []
    for current, directories, names in os.walk(ROOT):
        directories[:] = sorted(
            directory
            for directory in directories
            if directory not in EXCLUDED_DIRECTORIES
        )
        current_path = Path(current)
        files.extend(
            current_path / name
            for name in sorted(names)
            if name.lower().endswith(".md")
        )
    return files


def link_target(raw_target: str) -> str:
    target = raw_target.strip()
    if target.startswith("<") and ">" in target:
        return target[1 : target.index(">")]
    return target.split(maxsplit=1)[0]


errors: list[str] = []
files = markdown_files()
if not files:
    errors.append("repository contains no Markdown files")

for path in files:
    relative = path.relative_to(ROOT)
    try:
        content = path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        errors.append(f"{relative}: file is not valid UTF-8")
        continue

    lines = content.splitlines()
    first_content = next((line for line in lines if line.strip()), "")
    if not first_content.startswith("# "):
        errors.append(f"{relative}: first non-empty line must be one level-one heading")

    for line_number, line in enumerate(lines, start=1):
        if line.endswith((" ", "\t")):
            errors.append(f"{relative}:{line_number}: trailing whitespace")

    fence: str | None = None
    mermaid_lines: list[str] | None = None
    for line_number, line in enumerate(lines, start=1):
        stripped = line.strip()
        if fence is None and stripped.startswith(FENCE):
            fence = FENCE
            if stripped == FENCE + "mermaid":
                mermaid_lines = []
            continue
        if fence is not None and stripped == fence:
            if mermaid_lines is not None:
                first_mermaid_line = next(
                    (item.strip() for item in mermaid_lines if item.strip()), ""
                )
                if not first_mermaid_line:
                    errors.append(f"{relative}:{line_number}: empty Mermaid diagram")
                elif not MERMAID_START_PATTERN.match(first_mermaid_line):
                    errors.append(
                        f"{relative}:{line_number}: unrecognized Mermaid diagram declaration"
                    )
            fence = None
            mermaid_lines = None
            continue
        if mermaid_lines is not None:
            mermaid_lines.append(line)

    if fence is not None:
        errors.append(f"{relative}: unclosed fenced code block")

    for match in LINK_PATTERN.finditer(content):
        target = unquote(link_target(match.group(1)))
        if (
            not target
            or target.startswith(("#", "//"))
            or SCHEME_PATTERN.match(target)
        ):
            continue
        file_part = target.split("#", 1)[0].split("?", 1)[0]
        if not file_part:
            continue
        destination = (
            ROOT / file_part.lstrip("/")
            if file_part.startswith("/")
            else path.parent / file_part
        )
        if not destination.exists():
            line_number = content.count("\n", 0, match.start()) + 1
            errors.append(
                f"{relative}:{line_number}: local link target does not exist: {target}"
            )

if errors:
    print("Documentation validation failed:", file=sys.stderr)
    for error in errors:
        print(f"- {error}", file=sys.stderr)
    raise SystemExit(1)

print(f"Documentation validation passed for {len(files)} Markdown files.")
PY
