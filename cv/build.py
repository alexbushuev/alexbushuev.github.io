"""Build the CV PDFs from cv/*.html with headless Chromium.

    pip install playwright && playwright install chromium
    python cv/build.py

To change a CV, edit its HTML file and run the script again.
"""
import pathlib
import re
import shutil

from playwright.sync_api import sync_playwright

CV = pathlib.Path(__file__).resolve().parent
ROOT = CV.parent
MAX_PAGES = 2
NAMES = ["product_en", "data_en", "product_ru", "data_ru"]
# Links to the old file names are already out there, so they keep the product version.
OLD = {"product_en": "BushuevA_EN.pdf", "product_ru": "BushuevA_RU.pdf"}

with sync_playwright() as p:
    browser = p.chromium.launch()
    page = browser.new_page()
    for name in NAMES:
        kind, lang = name.split("_")
        out = ROOT / f"BushuevA_{kind.capitalize()}_{lang.upper()}.pdf"
        page.goto((CV / f"{name}.html").as_uri())
        page.evaluate("document.fonts.ready")
        pdf = page.pdf(prefer_css_page_size=True, print_background=True)
        pages = len(re.findall(rb"/Type\s*/Page\b", pdf))
        if not 1 <= pages <= MAX_PAGES:
            raise SystemExit(f"{out.name}: {pages} pages, the limit is {MAX_PAGES}")
        out.write_bytes(pdf)
        print(f"{out.name}: {pages} page(s)")
        if name in OLD:
            shutil.copyfile(out, ROOT / OLD[name])
            print(f"  copied to {OLD[name]}")
    browser.close()
