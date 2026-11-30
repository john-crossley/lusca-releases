#!/usr/bin/env python3
"""Update the Homebrew cask from GitHub's latest public release metadata."""

import json
from pathlib import Path
import re
import sys


def update_cask(cask, release):
    tag = release["tag_name"]
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError(f"Expected a vX.Y.Z release tag, got {tag!r}")
    version = tag[1:]
    archive = f"Lusca-{version}-arm64.zip"
    digest, = [asset.get("digest") for asset in release["assets"] if asset["name"] == archive]
    if not isinstance(digest, str) or not re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
        raise ValueError(f"Missing SHA-256 for {archive}")

    for key, value in (("version", version), ("sha256", digest[7:])):
        cask, count = re.subn(rf'^  {key} "[^"]+"$', f'  {key} "{value}"', cask, flags=re.M)
        if count != 1:
            raise ValueError(f"Expected one {key} entry in the cask")
    return cask


if __name__ == "__main__":
    try:
        release = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
        cask_path = Path("Casks/lusca.rb")
        current = cask_path.read_text(encoding="utf-8")
        updated = update_cask(current, release)
        if current != updated:
            cask_path.write_text(updated, encoding="utf-8")
    except (KeyError, ValueError, OSError) as error:
        sys.exit(f"Cannot update the Lusca cask: {error}")
