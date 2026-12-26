#!/usr/bin/env python3
"""Verify Physiverse artifact integrity and provenance by authoring mode.

Manifest example (paths are relative to --root):
{
  "version": 1,
  "run_id": "scene-001",
  "authoring_mode": "code",
  "artifacts": [
    {"path": "src/scene.py", "kind": "source",
     "sha256": "<64 hex>", "size_bytes": 120},
    {"path": "out/scene.png", "kind": "render",
     "generator_source": "src/scene.py",
     "sha256": "<64 hex>", "size_bytes": 2500}
  ]
}

For Blender mode, non-source assets instead require creator_method, e.g.
"blender-native", "blender-python", or "blender-ui". A .blend project is
allowed only when authoring_mode is "blender".

This verifies file integrity/provenance, not whether code was executed,
visual quality, or physical correctness.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path, PurePosixPath
from typing import Any

ASSET_KINDS = {
    "asset", "mesh", "texture", "material", "scene", "animation",
    "render", "image", "video", "geometry", "simulation", "project",
}


class ManifestError(Exception):
    """Invalid manifest or artifact."""


def resolve_file(root: Path, raw: Any, label: str, authoring_mode: str) -> Path:
    if not isinstance(raw, str) or not raw.strip():
        raise ManifestError(f"{label}: path must be a non-empty string")
    rel = PurePosixPath(raw)
    if rel.is_absolute() or not rel.parts or any(p in {"", ".", ".."} for p in rel.parts):
        raise ManifestError(f"{label}: unsafe relative path {raw!r}")
    if "\\\\" in raw or ":" in raw:
        raise ManifestError(f"{label}: use portable relative paths with forward slashes")

    cursor = root
    for part in rel.parts:
        cursor = cursor / part
        if cursor.is_symlink():
            raise ManifestError(f"{label}: symlinks are not allowed: {raw}")
    try:
        resolved = cursor.resolve(strict=True)
    except FileNotFoundError as exc:
        raise ManifestError(f"{label}: file does not exist: {raw}") from exc
    try:
        resolved.relative_to(root)
    except ValueError as exc:
        raise ManifestError(f"{label}: path escapes artifact root: {raw}") from exc
    if not resolved.is_file():
        raise ManifestError(f"{label}: expected a regular file: {raw}")
    if resolved.stat().st_size <= 0:
        raise ManifestError(f"{label}: file is empty: {raw}")
    if authoring_mode == "code" and resolved.suffix.lower() in {".blend", ".blend1"}:
        raise ManifestError(f"{label}: Blender project files are forbidden in CODE mode: {raw}")
    return resolved


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def verify(root: Path, manifest_path: Path) -> dict[str, Any]:
    try:
        payload = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, json.JSONDecodeError) as exc:
        raise ManifestError(f"cannot read manifest: {exc}") from exc

    if not isinstance(payload, dict) or payload.get("version") != 1:
        raise ManifestError("manifest must be an object with version: 1")
    authoring_mode = payload.get("authoring_mode")
    if authoring_mode not in {"code", "blender"}:
        raise ManifestError("authoring_mode must be exactly 'code' or 'blender'")

    artifacts = payload.get("artifacts")
    if not isinstance(artifacts, list) or not artifacts:
        raise ManifestError("manifest must contain a non-empty artifacts array")

    seen: set[str] = set()
    sources: set[str] = set()
    checked: list[tuple[dict[str, Any], Path]] = []

    for index, item in enumerate(artifacts):
        label = f"artifacts[{index}]"
        if not isinstance(item, dict):
            raise ManifestError(f"{label}: expected an object")
        raw_path = item.get("path")
        if not isinstance(raw_path, str) or raw_path in seen:
            raise ManifestError(f"{label}: missing or duplicate path {raw_path!r}")
        seen.add(raw_path)

        kind = item.get("kind")
        if kind != "source" and kind not in ASSET_KINDS:
            raise ManifestError(f"{label}: unsupported kind {kind!r}")
        file_path = resolve_file(root, raw_path, label, authoring_mode)

        expected_hash = item.get("sha256")
        if not isinstance(expected_hash, str) or len(expected_hash) != 64:
            raise ManifestError(f"{label}: sha256 must be 64 hexadecimal characters")
        try:
            int(expected_hash, 16)
        except ValueError as exc:
            raise ManifestError(f"{label}: sha256 contains non-hex characters") from exc
        if sha256_file(file_path).lower() != expected_hash.lower():
            raise ManifestError(f"{label}: SHA-256 mismatch for {raw_path}")

        size = item.get("size_bytes")
        if not isinstance(size, int) or size <= 0 or file_path.stat().st_size != size:
            raise ManifestError(f"{label}: invalid or mismatched size_bytes for {raw_path}")

        if kind == "source":
            sources.add(raw_path)
        elif authoring_mode == "code":
            if not isinstance(item.get("generator_source"), str):
                raise ManifestError(f"{label}: CODE mode assets require generator_source")
        else:
            creator = item.get("creator_method")
            if not isinstance(creator, str) or not creator.strip():
                raise ManifestError(f"{label}: BLENDER mode assets require creator_method")
        checked.append((item, file_path))

    for index, (item, _) in enumerate(checked):
        if item["kind"] == "source":
            continue
        generator = item.get("generator_source")
        if generator:
            if generator not in sources:
                raise ManifestError(
                    f"artifacts[{index}]: generator_source must reference a manifest source entry"
                )
            resolve_file(root, generator, f"artifacts[{index}].generator_source", authoring_mode)

    return {
        "status": "VERIFIED_INTEGRITY",
        "run_id": payload.get("run_id"),
        "authoring_mode": authoring_mode,
        "artifact_count": len(checked),
        "source_count": len(sources),
        "artifacts": [
            {
                "path": item["path"],
                "kind": item["kind"],
                "size_bytes": path.stat().st_size,
                "sha256": sha256_file(path),
                **({"generator_source": item["generator_source"]} if item.get("generator_source") else {}),
                **({"creator_method": item["creator_method"]} if item.get("creator_method") else {}),
            }
            for item, path in checked
        ],
        "note": "Integrity/provenance passed; visual and physical quality require separate evidence.",
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=".")
    parser.add_argument("--manifest", default="physiverse-artifacts.json")
    args = parser.parse_args()
    root = Path(args.root).resolve()
    if not root.is_dir():
        print("ERROR: artifact root is not a directory", file=sys.stderr)
        return 2
    try:
        manifest_path = resolve_file(root, args.manifest, "manifest", "blender")
        print(json.dumps(verify(root, manifest_path), indent=2, sort_keys=True))
        return 0
    except ManifestError as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
