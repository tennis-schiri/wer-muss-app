#!/usr/bin/env python3
"""Prepare a disposable CI checkout for a separate JUXILO iOS Beta app.
Never run this against a working tree intended for a public release.
"""
import argparse
import plistlib
import re
from pathlib import Path

APPS = {
    "wer-muss": ("de.juxilo.wermuss", "Wer muss?! Beta"),
    "punktlandung": ("de.juxilo.punktlandung", "Punktlandung! Beta"),
}
TEST_ADMOB_APP_ID = "ca-app-pub-3940256099942544~1458002511"

def badge_icon(icon):
    from PIL import Image, ImageDraw, ImageFont

    with Image.open(icon) as source:
        if source.size != (1024, 1024):
            raise RuntimeError(f"Unexpected app icon dimensions: {source.size}")
        original = source.convert("RGBA")
    canvas = Image.new("RGB", original.size, (0, 0, 0))
    canvas.paste(original, mask=original.getchannel("A"))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle((282, 858, 742, 1000), radius=40, fill=(247, 245, 89))
    font = ImageFont.load_default(size=82)
    draw.text((512, 929), "BETA", font=font, anchor="mm", fill=(20, 20, 41),
              stroke_width=2, stroke_fill=(20, 20, 41))
    canvas.save(icon, format="PNG")
    with Image.open(icon) as result:
        if result.mode != "RGB" or result.size != (1024, 1024):
            raise RuntimeError("Invalid rendered beta icon")
        result.verify()

def prepare(root, app, render_icon=True):
    original, name = APPS[app]
    beta = original + ".beta"
    project = root / "ios/Runner.xcodeproj/project.pbxproj"
    text = project.read_text()
    pattern = r"(?<=PRODUCT_BUNDLE_IDENTIFIER = )" + re.escape(original) + r"(?=;|\.RunnerTests;)"
    text, replacements = re.subn(pattern, beta, text)
    if replacements != 6:
        raise RuntimeError(f"Expected 6 original bundle settings, found {replacements}")
    project.write_text(text)

    runner = root / "ios/Runner"
    info = runner / "Info.plist"
    with info.open("rb") as stream:
        values = plistlib.load(stream)
    if values["CFBundleIdentifier"] != "$(PRODUCT_BUNDLE_IDENTIFIER)":
        raise RuntimeError("Unexpected CFBundleIdentifier")
    values["CFBundleDisplayName"] = name
    # Google's official iOS sample app; no live ad unit leaves this checkout.
    values["GADApplicationIdentifier"] = TEST_ADMOB_APP_ID
    values.pop("JuxiloProductionBannerID", None)
    with info.open("wb") as stream:
        plistlib.dump(values, stream, sort_keys=False)

    swift = runner / "AppDelegate.swift"
    source = swift.read_text()
    old = '"' + original + '.removeads"'
    if source.count(old) != 1:
        raise RuntimeError("Unexpected StoreKit product definition")
    swift.write_text(source.replace(old, '"' + beta + '.removeads"'))

    if render_icon:
        icon = runner / "Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png"
        if not icon.is_file():
            raise RuntimeError("App icon missing")
        badge_icon(icon)
    print(f"Prepared {name} ({beta}), StoreKit {beta}.removeads; test ads only.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--app", choices=APPS, required=True)
    parser.add_argument("--root", type=Path, required=True)
    args = parser.parse_args()
    prepare(args.root.resolve(), args.app)
