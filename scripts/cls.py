#!/usr/bin/env python3
"""cls — clear the terminal (ANSI, no subprocess)."""
import sys


def cls() -> None:
    sys.stdout.write("\033[H\033[2J")
    sys.stdout.flush()


if __name__ == "__main__":
    cls()
