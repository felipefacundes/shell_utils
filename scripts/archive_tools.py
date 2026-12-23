#!/usr/bin/env python3
"""archive_tools — build archive extract/compress commands as argv lists.

Shared by the PyQt extractors. Commands are NEVER shell strings: a
file named `$(rm -rf ~).zip` or a password containing quotes must be
data, not code. (unzip/7z/unrar still receive the password as an
argument, which is visible in `ps` while they run — that is a limit
of those tools, documented here rather than hidden.)
License: GPLv3 · Credits: Felipe Facundes
"""
import os
import subprocess


def extract_command(file, folder, password=None):
    """Return (argv, stdout_path) or (None, None) for unknown types.

    stdout_path is set for single-file decompressors whose output must
    be redirected to a file inside `folder` (never to the folder
    itself, which the old shell strings did).
    """
    lower = file.lower()
    base = os.path.basename(file)
    stem = base
    for compound in (".tar.gz", ".tar.bz2", ".tar.xz", ".tar.zst"):
        if lower.endswith(compound):
            stem = base[: -len(compound)]
            break
    else:
        stem = os.path.splitext(base)[0]
    out_file = os.path.join(folder, stem)

    if lower.endswith((".tar.gz", ".tgz")):
        return ["tar", "xvzf", file, "-C", folder, "--overwrite"], None
    if lower.endswith((".tar.bz2", ".tbz2", ".tbz")):
        return ["tar", "xvjf", file, "-C", folder, "--overwrite"], None
    if lower.endswith((".tar.xz", ".txz")):
        return ["tar", "xvJf", file, "-C", folder, "--overwrite"], None
    if lower.endswith((".tar.zst", ".tar")):
        return ["tar", "xvf", file, "-C", folder, "--overwrite"], None
    if lower.endswith(".zip"):
        argv = ["unzip", "-o"]
        if password:
            argv += ["-P", password]
        return [*argv, file, "-d", folder], None
    if lower.endswith(".rar"):
        argv = ["unrar", "x", "-ad"]
        if password:
            argv.append(f"-p{password}")
        return [*argv, file, folder], None
    if lower.endswith((".7z", ".iso")):
        argv = ["7z", "x"]
        if password:
            argv.append(f"-p{password}")
        return [*argv, file, f"-o{folder}", "-y"], None
    if lower.endswith(".gz"):
        return ["gunzip", "-c", file], out_file
    if lower.endswith(".xz"):
        return ["unxz", "-c", file], out_file
    if lower.endswith(".bz2"):
        return ["bunzip2", "-c", file], out_file
    if lower.endswith(".lzma"):
        return ["unlzma", "-c", file], out_file
    if lower.endswith(".z"):
        return ["uncompress", "-c", file], out_file
    if lower.endswith(".zst"):
        return ["zstd", "-d", file, "-o", out_file, "--force"], None
    if lower.endswith(".exe"):
        return ["cabextract", file, "-d", folder], None
    return None, None


def compress_file_commands(file, compression_type):
    """Return (list_of_argv, cleanup_paths) or (None, [])."""
    folder = os.path.dirname(os.path.abspath(file))
    name = os.path.basename(file)
    if compression_type == "zip":
        return [["zip", f"{file}.zip", file]], []
    if compression_type == "zst":
        return [["zstd", "--ultra", "-22", file, "-o", f"{file}.zst"]], []
    if compression_type == "7z":
        return [["7z", "a", f"{file}.7z", file]], []
    if compression_type == "rar":
        return [["rar", "a", "-p", f"{file}.rar", file]], []
    if compression_type == "tar.gz":
        return [["tar", "cvzf", f"{file}.tar.gz", "-C", folder, name]], []
    if compression_type == "tar.xz":
        return [["tar", "cvJf", f"{file}.tar.xz", "-C", folder, name]], []
    if compression_type == "tar.zst":
        return [
            ["tar", "cvf", f"{file}.tar", "-C", folder, name],
            ["zstd", "--ultra", "-22", f"{file}.tar", "-o", f"{file}.tar.zst"],
        ], [f"{file}.tar"]
    if compression_type == "tar":
        return [["tar", "cvf", f"{file}.tar", "-C", folder, name]], []
    return None, []


def compress_folder_commands(folder, compression_type):
    """Return (list_of_argv, cwd, cleanup_paths) or (None, None, [])."""
    folder = os.path.abspath(folder)
    parent = os.path.dirname(folder)
    name = os.path.basename(folder)
    if compression_type == "zip":
        return [["zip", "-r", f"{name}.zip", name]], parent, []
    if compression_type in ("zst", "tar.zst"):
        return [
            ["tar", "cf", f"{name}.tar", name],
            ["zstd", "--ultra", "-22", f"{name}.tar", "-o", f"{name}.tar.zst"],
        ], parent, [os.path.join(parent, f"{name}.tar")]
    if compression_type == "7z":
        return [["7z", "a", f"{name}.7z", name]], parent, []
    if compression_type == "rar":
        return [["rar", "a", "-p", f"{name}.rar", name]], parent, []
    if compression_type == "tar.gz":
        return [["tar", "cvzf", f"{name}.tar.gz", name]], parent, []
    if compression_type == "tar.xz":
        return [["tar", "cvJf", f"{name}.tar.xz", name]], parent, []
    if compression_type == "tar":
        return [["tar", "cvf", f"{name}.tar", name]], parent, []
    return None, None, []


def run_streaming(argv, output_window, cwd=None, stdout_path=None):
    """Run argv (no shell), streaming output to the GUI window."""
    stdout_target = subprocess.PIPE
    handle = None
    if stdout_path:
        handle = open(stdout_path, "wb")
        stdout_target = handle
    try:
        process = subprocess.Popen(
            argv, cwd=cwd, stdout=stdout_target, stderr=subprocess.STDOUT)
        output = ""
        if stdout_path is None:
            for raw in process.stdout:
                line = raw.decode(errors="replace").strip()
                output += line + "\n"
                output_window.append_output(line)
        process.wait()
        return process.returncode, output
    finally:
        if handle:
            handle.close()
