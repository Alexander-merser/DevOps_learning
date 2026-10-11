#!/usr/bin/env python3
"""Проверка доступности HTTP-эндпоинтов."""
from __future__ import annotations

import sys
import time
from dataclasses import dataclass

import requests


@dataclass
class Result:
    url: str
    ok: bool
    status: int | None
    elapsed_ms: float
    error: str | None = None


def check(url: str, timeout: float = 5.0) -> Result:
    start = time.perf_counter()
    try:
        r = requests.get(url, timeout=timeout)
        elapsed = (time.perf_counter() - start) * 1000
        return Result(url, r.ok, r.status_code, elapsed)
    except requests.RequestException as exc:
        elapsed = (time.perf_counter() - start) * 1000
        return Result(url, False, None, elapsed, str(exc))


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print("Usage: healthcheck.py <url> [<url> ...]", file=sys.stderr)
        return 2

    failed = 0
    for url in argv[1:]:
        res = check(url)
        mark = "OK " if res.ok else "FAIL"
        extra = f"status={res.status}" if res.status else f"error={res.error}"
        print(f"[{mark}] {res.url} {extra} {res.elapsed_ms:.0f}ms")
        if not res.ok:
            failed += 1

    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
