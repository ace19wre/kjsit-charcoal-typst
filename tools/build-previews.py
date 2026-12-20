"""Rebuild previews/ from the demos: one PDF and one contact sheet each.

Needs the `typst` CLI (0.15+) on PATH and Pillow (`pip install pillow`).
Run from anywhere: `python tools/build-previews.py`.
"""

import pathlib
import re
import subprocess
import tempfile
import time

from PIL import Image

ROOT = pathlib.Path(__file__).resolve().parent.parent
# Each preview, with the deck it is built from and the files that deck uses.
SHARED = ["kjsit", "assets"]
DECKS = {
    "charcoal": ("demo-charcoal.typ", ["demo-content.typ"]),
    "charcoal-light": ("demo-charcoal-light.typ", ["demo-content.typ"]),
    "lecture": ("demo-lecture.typ", []),
    "teaching": ("demo-teaching.typ", []),
    "manual": ("demo-manual.typ", []),
    "report": ("demo-report.typ", ["demo-report-content.typ", "demo-report.bib"]),
    "report-blue": ("demo-report-blue.typ", ["demo-report-content.typ", "demo-report.bib"]),
    "question-paper": ("demo-question-paper.typ", []),
}


def typst(*args):
    subprocess.run(["typst", "compile", "--root", str(ROOT), *args], check=True)


def source_time(paths):
    """When the given files last changed in git, as a UNIX timestamp.

    Decks without a `date` get this as their PDF creation date, so rebuilding
    unchanged sources gives byte-identical PDFs.
    """
    try:
        out = subprocess.run(
            ["git", "log", "-1", "--format=%ct", "--", *paths],
            cwd=ROOT, capture_output=True, text=True, check=True,
        ).stdout.strip()
        return int(out) if out else int(time.time())
    except (OSError, subprocess.CalledProcessError, ValueError):
        return int(time.time())


def contact_sheet(pages, out, cols=3, pad=8, background=(120, 120, 120)):
    """All pages on one image, `cols` across, in reading order."""
    images = [Image.open(p) for p in pages]
    w, h = images[0].size
    rows = -(-len(images) // cols)
    sheet = Image.new("RGB", (cols * (w + pad) + pad, rows * (h + pad) + pad), background)
    for i, image in enumerate(images):
        sheet.paste(image, (pad + (i % cols) * (w + pad), pad + (i // cols) * (h + pad)))
    sheet.save(out)


def main():
    out = ROOT / "previews"
    out.mkdir(exist_ok=True)
    for name, (deck, extra) in DECKS.items():
        source = str(ROOT / deck)
        stamp = str(source_time([deck, *extra, *SHARED]))
        typst(source, str(out / f"{name}.pdf"), "--creation-timestamp", stamp)
        with tempfile.TemporaryDirectory() as tmp:
            typst(source, str(pathlib.Path(tmp) / "page-{p}.png"), "--ppi", "60")
            pages = sorted(
                pathlib.Path(tmp).glob("page-*.png"),
                key=lambda p: int(re.search(r"(\d+)", p.stem).group(1)),
            )
            contact_sheet(pages, out / f"sheet-{name}.png")
        print(f"{name}: {len(pages)} pages")


if __name__ == "__main__":
    main()
