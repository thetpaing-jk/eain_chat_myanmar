"""Make review sheets and encode visually reviewed recipe illustrations with Pillow."""

import argparse
import hashlib
import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


ROOT = Path(__file__).resolve().parents[1]
REVIEW = ROOT / "recipe-image-review"
MANIFEST = REVIEW / "manifest.json"
PUBLIC = ROOT / "public" / "images" / "recipes"
SEEDS = (ROOT / "supabase/seed.sql", ROOT / "supabase/seeds/catalog-drafts.sql")


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_manifest(data):
    temp = MANIFEST.with_suffix(".tmp")
    temp.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    temp.replace(MANIFEST)


def review_sheet(output, entries):
    columns = min(4, len(entries))
    rows = (len(entries) + columns - 1) // columns
    width, height = 300, 255
    sheet = Image.new("RGB", (columns * width, rows * height), "#f6edd7")
    pen = ImageDraw.Draw(sheet)
    font = ImageFont.load_default(size=15)
    for i, (slug, source) in enumerate(entries):
        x, y = i % columns * width, i // columns * height
        with Image.open(source) as original:
            image = original.convert("RGB")
            image.thumbnail((width - 12, height - 32), Image.Resampling.LANCZOS)
            sheet.paste(image, (x + (width - image.width) // 2, y + 4))
        pen.text((x + 7, y + height - 25), slug, font=font, fill="#1c2340")
    sheet.save(output, quality=94)


def approve(entry, source, pilot):
    slug = entry["slug"]
    target = PUBLIC / f"{slug}.webp"
    if target.exists():
        if entry.get("webSha256") == digest(target):
            return
        raise ValueError(f"Refusing to replace untracked image: {target}")
    with Image.open(source) as original:
        if original.format != "PNG" or original.width < 960 or original.height < 720:
            raise ValueError(f"Invalid review source: {source}")
        if abs(original.width / original.height - 4 / 3) > 0.02:
            raise ValueError(f"Unexpected aspect ratio: {source}")
        image = original.convert("RGB")
        image.thumbnail((1200, 900), Image.Resampling.LANCZOS)
        temporary = target.with_suffix(".webp.tmp")
        image.save(temporary, "WEBP", quality=82, method=6)
        temporary.replace(target)
    entry.pop("source", None)
    entry.update({
        "originalOutput": source.name,
        "webPath": f"/images/recipes/{target.name}",
        "webSha256": digest(target),
        "webBytes": target.stat().st_size,
        "reviewStatus": "approved pilot" if pilot else "visually reviewed",
    })
    print(f"{slug}: {target.stat().st_size:,} bytes")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    action = parser.add_mutually_exclusive_group(required=True)
    action.add_argument("--sheet", type=Path)
    action.add_argument("--approve", action="store_true")
    parser.add_argument("slugs", nargs="+")
    options = parser.parse_args()

    catalog = {
        recipe["slug"]
        for seed in SEEDS
        for recipe in json.loads(seed.read_text(encoding="utf-8").split("$recipes$")[1])
        if recipe["review_status"] == "verified"
    }
    if set(options.slugs) - catalog:
        parser.error("Every requested slug must be present in the verified catalog.")
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8-sig"))
    entries = {entry["slug"]: entry for entry in manifest["samples"]}
    inputs = []
    for slug in options.slugs:
        entry = entries.get(slug)
        pilot = bool(entry and entry.get("asset"))
        if pilot:
            source = REVIEW / entry["asset"]
        elif entry is None:
            entry = json.loads((REVIEW / f"{slug}.json").read_text(encoding="utf-8-sig"))
            source = Path(entry["source"])
        else:
            source = PUBLIC / f"{slug}.webp"
        inputs.append((entry, source, pilot))

    if options.sheet:
        review_sheet(options.sheet, [(entry["slug"], source) for entry, source, _ in inputs])
    else:
        PUBLIC.mkdir(parents=True, exist_ok=True)
        for entry, source, pilot in inputs:
            approve(entry, source, pilot)
            entries[entry["slug"]] = entry
            manifest["samples"] = sorted(entries.values(), key=lambda item: item["slug"])
            write_manifest(manifest)
            if not pilot:
                (REVIEW / f"{entry['slug']}.json").unlink(missing_ok=True)


if __name__ == "__main__":
    main()
