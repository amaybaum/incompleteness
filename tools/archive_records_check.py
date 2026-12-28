#!/usr/bin/env python3
"""archive_records_check -- every research record the manuscripts cite is in the release archive.

The archive is what `git archive` writes, and `.gitattributes` keeps most research records out of it by
a hand-written list. A record newly cited in a paper was left out whenever nobody extended that list:
releases 3.2.0 and 3.2.1 lacked 14 and 17 cited paths. This check compares the two.

A cited path is any `verification/...` path in papers/*.md, book/*.md or README.md that exists in the
commit. A cited file must be in the archive. A cited folder must be there with all its files, unless
`.gitattributes` lists it as a container (`<folder>/* export-ignore`), of which one file is enough.

Exit 0 when nothing cited is missing; 1 otherwise. Runs its self-test first, every time.
"""
import io
import pathlib
import re
import subprocess
import sys
import tarfile

REPO = pathlib.Path(__file__).resolve().parent.parent
CITED = re.compile(r"verification/[A-Za-z0-9_./\-]+")
CONTAINER = re.compile(r"^(verification\S*)/\* export-ignore$", re.M)


def cited_paths(text):
    return {m.rstrip("./") for m in CITED.findall(text)}


def missing(cited, tree, archive, containers):
    """The comparison itself, isolated so the self-test can drive it. Maps a cited path to its lost files."""
    lost = {}
    for path in cited:
        files = {f for f in tree if f == path or f.startswith(path + "/")}
        gone = files - archive
        if gone and not (path in containers and files & archive):
            lost[path] = len(gone)
    return lost


def self_test():
    tree = {"verification/p/a/R.md", "verification/p/a/x.py", "verification/p/b/R.md", "verification/L.json"}
    boxes = {"verification/p"}
    cases = [
        ("everything archived", {"verification/p/a", "verification/L.json"}, tree, {}),
        ("folder left out", {"verification/p/b"}, tree - {"verification/p/b/R.md"}, {"verification/p/b": 1}),
        ("folder in part", {"verification/p/a"}, tree - {"verification/p/a/x.py"}, {"verification/p/a": 1}),
        ("file left out", {"verification/L.json"}, tree - {"verification/L.json"}, {"verification/L.json": 1}),
        ("container in part", {"verification/p"}, tree - {"verification/p/b/R.md"}, {}),
        ("container empty", {"verification/p"}, {"verification/L.json"}, {"verification/p": 3}),
        ("path that doesn't exist", {"verification/none"}, tree, {}),
    ]
    bad = [name for name, cited, archive, want in cases if missing(cited, tree, archive, boxes) != want]
    if cited_paths("see `verification/p/a/`, [b](../verification/p/b/R.md).") != {
            "verification/p/a", "verification/p/b/R.md"}:
        bad.append("reading of paths")
    return bad


def git(*args):
    return subprocess.run(["git", *args], cwd=REPO, capture_output=True, check=True).stdout


def main():
    bad = self_test()
    if bad:
        print("archive_records_check: SELF-TEST FAILED: " + "; ".join(bad))
        return 1
    tree = set(git("ls-tree", "-r", "--name-only", "-z", "HEAD").decode().split("\0")) - {""}
    with tarfile.open(fileobj=io.BytesIO(git("archive", "--worktree-attributes", "HEAD", "verification"))) as tar:
        archive = {m.name for m in tar if not m.isdir()}
    containers = set(CONTAINER.findall((REPO / ".gitattributes").read_text()))
    sources = [REPO / "README.md", *sorted(REPO.glob("papers/*.md")), *sorted(REPO.glob("book/*.md"))]
    where = {}
    for source in sources:
        for path in cited_paths(source.read_text(encoding="utf-8")):
            where.setdefault(path, []).append(str(source.relative_to(REPO)))
    lost = missing(where, tree, archive, containers)
    for path, n in sorted(lost.items()):
        print(f"archive_records_check: {path}: {n} file(s) not in the release archive; "
              f"cited in {', '.join(where[path])}")
    if lost:
        print("archive_records_check: FAILED -- add the records to .gitattributes (`<path> -export-ignore`)")
        return 1
    print(f"archive_records_check: OK ({len(where)} cited paths, all in the release archive; self-test passed)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
