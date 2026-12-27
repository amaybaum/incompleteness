"""One exact upstream release. Single-process download, decoding, hashing and cleanup."""
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import platform
import stat
import sys
import time
from urllib.request import Request, urlopen
from urllib.parse import urlparse
from guard import digest, require

ROOT = 'lean-4.33.0-linux'
NAME = ROOT + '.tar.zst'
URL = 'https://github.com/leanprover/lean4/releases/download/v4.33.0/' + NAME
ARCHIVE = '4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c'
SIZE = 574882764
ASSET = 508371049


def obtain(dst):
    # No repository token on this independent upstream request.
    hasher = hashlib.sha256()
    count = 0
    with urlopen(Request(URL, headers={'User-Agent': 'WP3-restricted'}), timeout=90) as stream:
        end = urlparse(stream.url)
        require(end.scheme == 'https' and end.hostname in
                {'github.com', 'release-assets.githubusercontent.com', 'objects.githubusercontent.com'}
                and stream.status == 200, 'release transport')
        with dst.open('xb') as target:
            while True:
                block = stream.read(1 << 20)
                if not block:
                    break
                count += len(block)
                require(count <= SIZE, 'oversized asset')
                hasher.update(block)
                target.write(block)
    require(count == SIZE and hasher.hexdigest() == ARCHIVE, 'unauthenticated asset')


def unpack(archive, dest):
    # Decode verified tar.zst in the bounded supervisor. No external filter or tar process.
    lib = C.CDLL('libarchive.so.13')
    ptr = C.c_void_p
    def fn(name, ret, *args):
        f = getattr(lib, 'archive_' + name)
        f.restype, f.argtypes = ret, args
        return f
    new = fn('read_new', ptr)
    enable = fn('read_support_filter_zstd', C.c_int, ptr)
    tar = fn('read_support_format_tar', C.c_int, ptr)
    load = fn('read_open_filename', C.c_int, ptr, C.c_char_p, C.c_size_t)
    advance = fn('read_next_header', C.c_int, ptr, C.POINTER(ptr))
    name = fn('entry_pathname', C.c_char_p, ptr)
    extract = fn('read_extract', C.c_int, ptr, ptr, C.c_int)
    free = fn('read_free', C.c_int, ptr)
    error = fn('error_string', C.c_char_p, ptr)
    version = fn('version_string', C.c_char_p)().decode()
    start = Path.cwd()
    handle = new()
    require(handle, 'archive allocation')
    try:
        require(enable(handle) == 0 and tar(handle) == 0, 'native decoder unavailable')
        require(load(handle, os.fsencode(archive), 1 << 18) == 0, 'could not open asset')
        os.chdir(dest)
        entry = ptr()
        while True:
            code = advance(handle, C.byref(entry))
            if code == 1:
                break
            if code != 0:
                raise RuntimeError('header ' + str(error(handle)))
            relative = Path(os.fsdecode(name(entry)))
            require(relative.parts[0] == ROOT and '..' not in relative.parts, 'archive root')
            if extract(handle, entry, 0x10000 | 0x200 | 0x100) != 0:
                raise RuntimeError('extract ' + str(relative) + ' ' + str(error(handle)))
    finally:
        os.chdir(start)
        require(free(handle) == 0, 'archive close')
    return version


def tree_digest(base):
    # Canonical release manifest covers a superset of all reachable imports, private files
    # and dynamic libraries. Rebuildable from the pinned asset without custom host state.
    rows = []
    mods = []
    for top, dirs, files in os.walk(base, followlinks=False):
        for f in files + [d for d in dirs if os.path.islink(os.path.join(top, d))]:
            path = Path(top) / f
            rel = path.relative_to(base).as_posix()
            if path.is_symlink():
                require(path.resolve().is_relative_to(base), 'external release link')
                ident = 'link:' + os.readlink(path)
            else:
                require(stat.S_ISREG(path.stat().st_mode), 'special release file')
                ident = digest(path)
            rows.append([rel, ident])
            if rel.startswith('lib/lean/') and rel.endswith('.olean'):
                mods.append(rel[9:-6].replace('/', '.'))
    require(len(set(mods)) == len(mods) and {'Lean', 'Std', 'Init'} <= set(mods), 'root modules')
    data = json.dumps(sorted(rows), ensure_ascii=True, separators=(',', ':')).encode()
    return hashlib.sha256(data).hexdigest(), len(rows), sorted(mods)


def setup(out, tools):
    require(sys.platform == 'linux' and platform.machine() == 'x86_64', 'platform')
    times = {}
    t = time.process_time()
    record = dict(sha256=ARCHIVE, release=URL, bytes=SIZE, asset=ASSET, cpu=times,
                  host=dict(machine=platform.machine(), kernel=platform.release(),
                            image=os.getenv('ImageOS'), build=os.getenv('ImageVersion'),
                            python=sys.version, system=platform.libc_ver(), os=digest('/etc/os-release'),
                            loader=digest('/lib64/ld-linux-x86-64.so.2'),
                            libc=digest('/lib/x86_64-linux-gnu/libc.so.6'),
                            archive=digest('/usr/lib/x86_64-linux-gnu/libarchive.so.13'),
                            zstd=digest('/usr/lib/x86_64-linux-gnu/libzstd.so.1')))
    out['distribution'] = record
    asset = tools / NAME
    obtain(asset)
    record['authenticated'] = True
    times['download_hash'] = time.process_time() - t
    t = time.process_time()
    folder = tools / 'distribution'
    folder.mkdir()
    record['decoder'] = unpack(asset, folder)
    base = folder / ROOT
    require(set(folder.iterdir()) == {base}, 'extra installation root')
    times['extract'] = time.process_time() - t
    t = time.process_time()
    pins = {s.split()[1]: s.split()[0] for s in (tools/'Toolchain.sha256').read_text().splitlines()}
    require(len(pins) == 6 and all(digest(base / k) == v for k, v in pins.items()), 'R1 pins')
    record['pins'] = pins
    record['tree'], record['members'], mods = tree_digest(base)
    record['available_modules'] = len(mods)
    times['manifest'] = time.process_time() - t
    return base, mods
