#!/usr/bin/env python3
"""
Builds a deterministic audio synthesis manifest from a JSON list of lexemes.
Used to batch-synthesize .opus audio clips offline with language-specific
voice adapters (Arabic, Persian, Dari, Pashto, Urdu, Turkish).
"""

import hashlib
import json
import re
import sys
from pathlib import Path

_SAFE_PROFILE_RE = re.compile(r"^[A-Za-z0-9._-]+$")


def text_hash(vocalized_text: str) -> str:
    return hashlib.sha256(vocalized_text.strip().encode("utf-8")).hexdigest()


def build_manifest(lexemes_path: Path, voice_profile_id: str, out_path: Path) -> None:
    if not _SAFE_PROFILE_RE.match(voice_profile_id) or ".." in voice_profile_id:
        raise ValueError(f"Invalid voice_profile_id: {voice_profile_id!r}")

    lexemes = json.loads(lexemes_path.read_text(encoding="utf-8"))
    manifest = []
    for item in lexemes:
        text = (item.get("vocalized_form") or item.get("written_form") or "").strip()
        if not text:
            raise ValueError(
                f"Lexeme {item.get('id')!r} has empty vocalized_form and written_form"
            )
        digest = text_hash(text)
        manifest.append({
            "lexeme_id": item["id"],
            "voice_profile_id": voice_profile_id,
            "register_id": item["register_id"],
            "text": text,
            "text_hash": digest,
            "output_file": f"audio/{voice_profile_id}/{digest}.opus",
            "verified_by_human": False,
        })

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Wrote {len(manifest)} entries to {out_path}")


if __name__ == "__main__":
    if len(sys.argv) != 4:
        print("Usage: audio_manifest.py <lexemes.json> <voice_profile_id> <out_manifest.json>")
        sys.exit(1)
    build_manifest(Path(sys.argv[1]), sys.argv[2], Path(sys.argv[3]))
