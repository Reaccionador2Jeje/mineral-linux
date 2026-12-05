#!/usr/bin/env python3
"""Check the ISO package selection against Debian Trixie amd64 indexes.

Uses only Python's standard library. Downloads official signed-repository
package indexes over HTTPS (APT itself still authenticates packages during a
real build). Intended as an early typo/stale-package check, not a replacement
for a complete live-build dependency resolution.
"""
from __future__ import annotations

import argparse
import lzma
import os
from pathlib import Path
import sys
import tempfile
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
PACKAGE_LIST = ROOT / "config/package-lists/mineral.list.chroot"
AREAS = ("main", "contrib", "non-free", "non-free-firmware")
BASE_URL = "https://deb.debian.org/debian/dists/trixie"


def selected_packages() -> list[str]:
    result: list[str] = []
    for number, raw in enumerate(PACKAGE_LIST.read_text(encoding="utf-8").splitlines(), 1):
        line = raw.split("#", 1)[0].strip()
        if not line:
            continue
        package = line.split()[0]
        if package not in result:
            result.append(package)
    return result


def get_index(area: str, cache: Path) -> Path:
    cache.mkdir(parents=True, exist_ok=True)
    target = cache / f"{area}-amd64-Packages.xz"
    if target.is_file() and target.stat().st_size:
        return target

    url = f"{BASE_URL}/{area}/binary-amd64/Packages.xz"
    request = Request(url, headers={"User-Agent": "MineralLinux-package-check/1.0"})
    fd, temporary_name = tempfile.mkstemp(prefix=f"{area}-", suffix=".xz", dir=cache)
    try:
        with os.fdopen(fd, "wb") as output, urlopen(request, timeout=90) as response:
            if response.status != 200:
                raise RuntimeError(f"Debian devolvió HTTP {response.status} al descargar {url}")
            while chunk := response.read(1024 * 1024):
                output.write(chunk)
        # Reject truncated / invalid xz before keeping a cache entry.
        with lzma.open(temporary_name, "rb") as stream:
            while stream.read(1024 * 1024):
                pass
        os.replace(temporary_name, target)
    except Exception:
        try:
            os.unlink(temporary_name)
        except FileNotFoundError:
            pass
        raise
    return target


def names_from_index(index: Path) -> set[str]:
    names: set[str] = set()
    with lzma.open(index, "rt", encoding="utf-8", errors="replace") as stream:
        for line in stream:
            if line.startswith("Package: "):
                names.add(line.partition(":")[2].strip())
    return names


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--index-dir",
        type=Path,
        default=Path(tempfile.gettempdir()) / "mineral-linux-debian-indexes",
        help="Directorio de caché de los índices oficiales de Debian.",
    )
    args = parser.parse_args()

    selected = selected_packages()
    available: set[str] = set()
    for area in AREAS:
        path = get_index(area, args.index_dir)
        available.update(names_from_index(path))

    missing = sorted(set(selected) - available)
    print(f"Paquetes solicitados: {len(selected)}; índices consultados: Debian Trixie amd64 ({', '.join(AREAS)}).")
    if missing:
        print("No encontrados en los índices consultados:", file=sys.stderr)
        for name in missing:
            print(f"  - {name}", file=sys.stderr)
        return 1
    print("Todos los paquetes declarados existen en Debian Trixie amd64.")
    print("Esto solo verifica nombres; live-build aún debe resolver dependencias y construir la ISO.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
