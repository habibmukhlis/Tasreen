#!/usr/bin/env python3
"""Generate canonical audio_assets manifest and pending local TTS synthesis jobs.

Uses the exact same SHA-256 hash format as Dart's `computeAudioTextHash`:
    sha256(f"{voice_profile_id}|{register_id}|{vocalized_text.strip()}")

Example:
    python3 scripts/generate_audio_manifest.py \
      --pack assets/seeds/sample_ar_fa_pack.json \
      --audio-dir build/audio_clips \
      --cdn-base https://cdn.example.com/audio \
      --out build/audio_manifest.json
"""

from __future__ import annotations

import argparse
import hashlib
import json
import time
from pathlib import Path
from typing import Any


def compute_audio_text_hash(
    voice_profile_id: str,
    register_id: str,
    vocalized_text: str,
) -> str:
    payload = f"{voice_profile_id}|{register_id}|{vocalized_text.strip()}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def build_manifest(
    pack: dict[str, Any],
    audio_dir: Path,
    cdn_base: str,
    fmt: str = "opus",
) -> dict[str, Any]:
    now_ms = int(time.time() * 1000)
    profiles_by_register: dict[str, list[dict[str, Any]]] = {}
    for profile in pack.get("voice_profiles", []):
        profiles_by_register.setdefault(profile["register_id"], []).append(profile)

    audio_assets: list[dict[str, Any]] = []
    pending_jobs: list[dict[str, Any]] = []
    seen_hashes: set[str] = set()

    for lexeme in pack.get("lexemes", []):
        register_id = lexeme["register_id"]
        vocalized = lexeme["vocalized_form"]
        for profile in profiles_by_register.get(register_id, []):
            profile_id = profile["id"]
            text_hash = compute_audio_text_hash(profile_id, register_id, vocalized)
            if text_hash in seen_hashes:
                continue
            seen_hashes.add(text_hash)

            rel_name = f"{profile_id}/{text_hash}.{fmt}"
            clip_path = audio_dir / rel_name
            asset_id = f"aud_{text_hash[:16]}"

            if clip_path.is_file():
                remote_url = (
                    f"{cdn_base.rstrip('/')}/{rel_name}" if cdn_base else None
                )
                audio_assets.append(
                    {
                        "id": asset_id,
                        "voice_profile_id": profile_id,
                        "lexeme_id": lexeme["id"],
                        "text_hash": text_hash,
                        "remote_url": remote_url,
                        "local_path": None,
                        "duration_ms": 0,
                        "format": fmt,
                        "verified_by_human": False,
                        "updated_at_ms": now_ms,
                    }
                )
            else:
                pending_jobs.append(
                    {
                        "asset_id": asset_id,
                        "voice_profile_id": profile_id,
                        "model_version": profile["model_version"],
                        "register_id": register_id,
                        "lexeme_id": lexeme["id"],
                        "vocalized_text": vocalized,
                        "text_hash": text_hash,
                        "output_path": str(clip_path),
                    }
                )

    return {
        "generated_at_ms": now_ms,
        "format": fmt,
        "audio_assets": audio_assets,
        "pending_synthesis_jobs": pending_jobs,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pack", type=Path, required=True, help="Seed pack JSON file")
    parser.add_argument(
        "--audio-dir",
        type=Path,
        default=Path("build/audio_clips"),
        help="Directory where pre-synthesized .opus files live",
    )
    parser.add_argument(
        "--cdn-base",
        type=str,
        default="",
        help="Base CDN URL prefix for uploaded audio assets",
    )
    parser.add_argument("--format", type=str, default="opus")
    parser.add_argument("--out", type=Path, required=True, help="Output manifest JSON")
    args = parser.parse_args()

    pack = json.loads(args.pack.read_text(encoding="utf-8"))
    manifest = build_manifest(pack, args.audio_dir, args.cdn_base, fmt=args.format)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(
        f"Wrote {len(manifest['audio_assets'])} ready assets and "
        f"{len(manifest['pending_synthesis_jobs'])} pending TTS jobs to {args.out}"
    )


if __name__ == "__main__":
    main()
