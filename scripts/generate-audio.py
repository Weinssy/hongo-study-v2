import asyncio
import json
import subprocess
import sys
import tempfile
from pathlib import Path

import edge_tts

VOICE = "ja-JP-NanamiNeural"
CONCURRENCY = 8


async def generate_one(
    sem: asyncio.Semaphore, text: str, out_path: Path, tmp_dir: Path
) -> bool:
    if out_path.exists() and out_path.stat().st_size > 200:
        return True

    raw_path = tmp_dir / f"raw_{out_path.name}"
    async with sem:
        for attempt in range(3):
            try:
                communicate = edge_tts.Communicate(text, VOICE, rate="-6%")
                await communicate.save(str(raw_path))
                proc = await asyncio.create_subprocess_exec(
                    "ffmpeg",
                    "-loglevel",
                    "error",
                    "-i",
                    str(raw_path),
                    "-af",
                    "silenceremove=start_periods=1:start_silence=0.04:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_silence=0.04:start_threshold=-45dB,areverse",
                    "-ac",
                    "1",
                    "-ar",
                    "24000",
                    "-b:a",
                    "24k",
                    "-y",
                    str(out_path),
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                )
                await proc.wait()
                if raw_path.exists():
                    raw_path.unlink()
                if proc.returncode == 0 and out_path.exists() and out_path.stat().st_size > 200:
                    return True
            except Exception:
                await asyncio.sleep(0.6 * (attempt + 1))
        return False


async def main() -> None:
    if len(sys.argv) < 3:
        print("Usage: python generate-audio.py <targets.json> <audio_dir>", file=sys.stderr)
        sys.exit(2)

    targets = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    audio_dir = Path(sys.argv[2])
    audio_dir.mkdir(parents=True, exist_ok=True)
    sem = asyncio.Semaphore(CONCURRENCY)

    with tempfile.TemporaryDirectory() as tmp:
        tmp_dir = Path(tmp)
        tasks = [
            generate_one(sem, item["ttsText"], audio_dir / item["fileName"], tmp_dir)
            for item in targets
        ]
        results = await asyncio.gather(*tasks)

    ok_count = sum(1 for r in results if r)
    failed = [item["ttsText"] for item, ok in zip(targets, results) if not ok]
    print(f"Generated/verified {ok_count}/{len(targets)} MP3 clips. Failed: {len(failed)}")
    if failed:
        print("Failed samples:", failed[:10], file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    asyncio.run(main())
