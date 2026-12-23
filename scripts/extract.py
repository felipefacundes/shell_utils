#!/usr/bin/env python3
# extract.py — extract an archive by extension.
# Compound extensions (.tar.gz, .tar.bz2, ...) are matched first: the
# old version used os.path.splitext, which turned .tar.gz into .gz and
# made every tar branch dead code. Unknown formats and extractor
# failures exit non-zero instead of silently doing nothing.
# Usage: extract.py FILE
# License: GPLv3 · Credits: Felipe Facundes
import subprocess
import sys

COMMANDS = [
    ((".tar.bz2", ".tbz2", ".tbz"), ["tar", "xvjf"]),
    ((".tar.gz", ".tgz"), ["tar", "xvzf"]),
    ((".tar.xz", ".txz"), ["tar", "xvJf"]),
    ((".tar.zst", ".tar"), ["tar", "xvf"]),
    ((".zip",), ["unzip"]),
    ((".rar",), ["unrar", "x", "-ad"]),
    ((".7z", ".iso"), ["7z", "x"]),
    ((".gz",), ["gunzip"]),
    ((".bz2",), ["bunzip2"]),
    ((".xz",), ["unxz"]),
    ((".lzma",), ["unlzma"]),
    ((".zst",), ["unzstd"]),
    ((".z",), ["uncompress"]),
    ((".exe",), ["cabextract"]),
]


def extract_file(file_path: str) -> int:
    lower = file_path.lower()
    for extensions, command in COMMANDS:
        if lower.endswith(extensions):
            return subprocess.call([*command, file_path])
    print(f"extract.py: unknown archive format: {file_path}", file=sys.stderr)
    return 2


def main(argv=None) -> int:
    argv = sys.argv[1:] if argv is None else argv
    if len(argv) != 1:
        print("Usage: extract.py FILE", file=sys.stderr)
        return 2
    return extract_file(argv[0])


if __name__ == "__main__":
    sys.exit(main())
