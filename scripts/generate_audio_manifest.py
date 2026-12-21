#!/usr/bin/env python3
"""Offline audio manifest builder and optional batch TTS synthesis driver.

Computes canonical SHA-256 text hashes matching Dart's `computeAudioTextHash`:
    sha256(f"{voice_profile_id}|{register_id}|{vocalized_text.strip()}")

Examples:
    # Build manifest & asset stubs (dry run, no synthesis):
    python3 scripts/generate_audio_manifest.py \
        --packs content/packs/sample_ar_lev_from_fa_pack.json \
        --manifest-out build/audio_manifest.json \
        --assets-out build/audio_assets.json \
        --verify-tashkeel

    # Run a local TTS adapter command + ffmpeg Opus encoding:
    python3 scripts/generate_audio_manifest.py \
        --packs content/packs/sample_ar_lev_from_fa_pack.json \
        --out-dir build/audio_clips \
        --synthesize-cmd 'python3 local_tts.py --profile {voice_profile_id} --text {text} --out {output_wav}' \
        --encode-opus \
        --base-cdn-url https://cdn.example.com/audio-packs
"""

from __future__ import annotations

import argparse
import hashlib
import json
import shlex
import subprocess
import sys
import time
from pathlib import Path
from typing import Any

ARABIC_DIACRITICS = set("\u064B\u064C\u064D\u064E\u064F\u0650\u0651\u0652\u0653\u0654\u0655\u0670")


def compute_audio_text_hash(voice_profile_id: str, register_id: str, vocalized_text: str) -> str:
    payload = f"{voice_profile_id}|{register_id}|{vocalized_text.strip()}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def has_arabic_diacritics(text: str) -> bool:
    return any(ch in ARABIC_DIACRITICS for ch in text)


def probe_duration_ms(audio_path: Path) -> int:
    try:
        proc = subprocess.run(
            [
                "ffprobe",
                "-v",
                "error",
                "-show_entries",
                "format=duration",
                "-of",
                "default=noprint_wrappers=1:nokey=1",
                str(audio_path),
            ],
            check=True,
            capture_output=True,
            text=True,
        )
        return int(round(float(proc.stdout.strip()) * 1000))
    except (FileNotFoundError, subprocess.CalledProcessError, ValueError):
        return 0


def build_manifest(pack_paths: list[Path], verify_tashkeel: bool) -> tuple[list[dict[str, Any]], list[str]]:
    profiles_by_register: dict[str, list[dict[str, Any]]] = {}
    lexemes: list[dict[str, Any]] = []
    warnings: list[str] = []

    for pack_path in pack_paths:
        data = json.loads(pack_path.read_text(encoding="utf-8"))
        for vp in data.get("voice_profiles", []):
            profiles_by_register.setdefault(vp["register_id"], []).append(vp)
        lexemes.extend(data.get("lexemes", []))

    seen_hashes: dict[str, dict[str, Any]] = {}
    for lex in lexemes:
        reg_id = lex["register_id"]
        vocalized = lex.get("vocalized_form", "").strip()
        if not vocalized:
            warnings.append(f"MISSING_VOCALIZED_TEXT: lexeme={lex['id']} register={reg_id}")
            continue

        if reg_id.startswith("ar-") and not has_arabic_diacritics(vocalized):
            msg = f"NO_TASHKEEL: lexeme={lex['id']} register={reg_id} text={vocalized}"
            warnings.append(msg)
            if verify_tashkeel:
                continue

        profiles = profiles_by_register.get(reg_id, [])
        if not profiles:
            warnings.append(f"NO_VOICE_PROFILE: lexeme={lex['id']} register={reg_id}")
            continue

        for vp in profiles:
            vp_id = vp["id"]
            text_hash = compute_audio_text_hash(vp_id, reg_id, vocalized)
            if text_hash not in seen_hashes:
                seen_hashes[text_hash] = {
                    "asset_id": f"aud_{text_hash[:16]}",
                    "text_hash": text_hash,
                    "voice_profile_id": vp_id,
                    "model_version": vp.get("model_version", ""),
                    "register_id": reg_id,
                    "lexeme_id": lex["id"],
                    "vocalized_text": vocalized,
                    "transliteration": lex.get("transliteration", ""),
                }

    return list(seen_hashes.values()), warnings


def synthesize_job(
    job: dict[str, Any],
    out_dir: Path,
    cmd_template: str,
    encode_opus: bool,
    opus_bitrate: str,
) -> tuple[Path, int]:
    profile_dir = out_dir / job["voice_profile_id"]
    profile_dir.mkdir(parents=True, exist_ok=True)
    wav_path = profile_dir / f"{job['text_hash']}.wav"
    final_path = profile_dir / f"{job['text_hash']}.opus" if encode_opus else wav_path

    if not final_path.exists():
        args = [
            part.format(
                text=job["vocalized_text"],
                output_wav=str(wav_path),
                voice_profile_id=job["voice_profile_id"],
                register_id=job["register_id"],
                text_hash=job["text_hash"],
            )
            for part in shlex.split(cmd_template)
        ]
        subprocess.run(args, check=True)
        if encode_opus:
            subprocess.run(
                [
                    "ffmpeg",
                    "-y",
                    "-i",
                    str(wav_path),
                    "-ac",
                    "1",
                    "-c:a",
                    "libopus",
                    "-b:a",
                    opus_bitrate,
                    str(final_path),
                ],
                check=True,
                capture_output=True,
            )
            wav_path.unlink(missing_ok=True)

    return final_path, probe_duration_ms(final_path)


def main() -> int:
    parser = argparse.ArgumentParser(description="Build canonical TTS manifest and audio_assets rows.")
    parser.add_argument("--packs", nargs="+", required=True, type=Path, help="Input content pack JSON files.")
    parser.add_argument("--manifest-out", type=Path, default=Path("build/audio_manifest.json"))
    parser.add_argument("--assets-out", type=Path, default=Path("build/audio_assets.json"))
    parser.add_argument("--out-dir", type=Path, default=Path("build/audio_clips"))
    parser.add_argument("--base-cdn-url", default="", help="CDN base URL for remote_url entries.")
    parser.add_argument("--synthesize-cmd", default="", help="Optional local TTS command template (no shell).")
    parser.add_argument("--encode-opus", action="store_true", help="Transcode synthesized WAV to mono Opus via ffmpeg.")
    parser.add_argument("--opus-bitrate", default="32k")
    parser.add_argument("--verify-tashkeel", action="store_true", help="Fail if any Arabic lexeme lacks diacritics.")
    args = parser.parse_args()

    jobs, warnings = build_manifest(args.packs, verify_tashkeel=args.verify_tashkeel)
    for w in warnings:
        print(f"[WARN] {w}", file=sys.stderr)

    if args.verify_tashkeel and any(w.startswith("NO_TASHKEEL:") for w in warnings):
        print("Tashkeel verification failed.", file=sys.stderr)
        return 1

    now_ms = int(time.time() * 1000)
    fmt = "opus" if args.encode_opus else "wav"
    assets: list[dict[str, Any]] = []

    for job in jobs:
        duration_ms = 0
        if args.synthesize_cmd:
            _, duration_ms = synthesize_job(
                job=job,
                out_dir=args.out_dir,
                cmd_template=args.synthesize_cmd,
                encode_opus=args.encode_opus,
                opus_bitrate=args.opus_bitrate,
            )
        remote_url = None
        if args.base_cdn_url:
            base = args.base_cdn_url.rstrip("/")
            remote_url = f"{base}/{job['voice_profile_id']}/{job['text_hash']}.{fmt}"

        assets.append(
            {
                "id": job["asset_id"],
                "voice_profile_id": job["voice_profile_id"],
                "lexeme_id": job["lexeme_id"],
                "text_hash": job["text_hash"],
                "remote_url": remote_url,
                "local_path": None,
                "duration_ms": duration_ms,
                "format": fmt,
                "verified_by_human": False,
                "updated_at_ms": now_ms,
            }
        )

    args.manifest_out.parent.mkdir(parents=True, exist_ok=True)
    args.manifest_out.write_text(json.dumps(jobs, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    args.assets_out.parent.mkdir(parents=True, exist_ok=True)
    args.assets_out.write_text(json.dumps(assets, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    print(f"Generated {len(jobs)} deduplicated audio job(s) -> {args.manifest_out}")
    print(f"Generated {len(assets)} audio_assets row(s) -> {args.assets_out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
