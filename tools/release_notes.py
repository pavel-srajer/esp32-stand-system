#!/usr/bin/env python3
"""Poznámky k vydání z CHANGELOG.md (česky) a CHANGELOG.en.md (anglicky).

  python3 tools/release_notes.py v0.21.0            # vypíše poznámky (Markdown) pro GitHub Release
  python3 tools/release_notes.py v0.21.0 --check    # jen ověří, že verze má poznámky v obou souborech

Sekce verze začíná nadpisem "## vX.Y.Z" (za ním může být datum) a končí dalším "## ".
"""
import os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
FILES = [("CHANGELOG.md", "Česky"), ("CHANGELOG.en.md", "English")]


def section(path, ver):
    text = open(os.path.join(ROOT, path), encoding="utf-8").read()
    m = re.search(r"^## " + re.escape(ver) + r"\b[^\n]*\n(.*?)(?=^## |\Z)", text, re.M | re.S)
    if not m:
        return None
    body = m.group(1).strip()
    return body if re.search(r"^- ", body, re.M) else None


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if len(args) != 1:
        sys.exit(__doc__)
    ver = args[0] if args[0].startswith("v") else "v" + args[0]
    parts, missing = [], []
    for path, lang in FILES:
        body = section(path, ver)
        if body is None:
            missing.append(path)
        else:
            parts.append(f"## {lang}\n\n" + re.sub(r"^### ", "#### ", body, flags=re.M))
    if missing:
        sys.exit(f"Chybí poznámky k {ver} v: {', '.join(missing)} (sekce '## {ver}' s aspoň jednou položkou)")
    if "--check" in sys.argv:
        print(f"Poznámky k {ver}: OK")
        return
    print("\n\n---\n\n".join(parts))


if __name__ == "__main__":
    main()
