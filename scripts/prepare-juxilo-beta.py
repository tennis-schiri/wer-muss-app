#!/usr/bin/env python3
"""Prepare a disposable CI checkout for a separate JUXILO iOS Beta app.
Never run this against a working tree intended for a public release.
"""
import argparse
import plistlib
import re
import subprocess
import tempfile
from pathlib import Path

APPS = {
    "wer-muss": ("de.juxilo.wermuss", "Wer muss?! Beta"),
    "punktlandung": ("de.juxilo.punktlandung", "Punktlandung! Beta"),
}
TEST_ADMOB_APP_ID = "ca-app-pub-3940256099942544~1458002511"

SWIFT = """
import AppKit
import Foundation

let url = URL(fileURLWithPath: CommandLine.arguments[1])
guard let original = NSImage(contentsOf: url),
      let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024,
          bitsPerSample: 8, samplesPerPixel: 3, hasAlpha: false, isPlanar: false,
          colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0),
      let context = NSGraphicsContext(bitmapImageRep: bitmap) else {
    fatalError("Cannot load Beta app icon")
}
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = context
NSColor.black.setFill()
NSBezierPath(rect: NSRect(x: 0, y: 0, width: 1024, height: 1024)).fill()
original.draw(in: NSRect(x: 0, y: 0, width: 1024, height: 1024),
              from: .zero, operation: .sourceOver, fraction: 1)
let rect = NSRect(x: 282, y: 24, width: 460, height: 142)
NSColor(srgbRed: 0.97, green: 0.96, blue: 0.35, alpha: 1).setFill()
NSBezierPath(roundedRect: rect, xRadius: 40, yRadius: 40).fill()
let label = "BETA" as NSString
let attrs: [NSAttributedString.Key: Any] = [
    .font: NSFont.systemFont(ofSize: 82, weight: .heavy),
    .foregroundColor: NSColor(srgbRed: 0.08, green: 0.08, blue: 0.16, alpha: 1)
]
let size = label.size(withAttributes: attrs)
label.draw(at: NSPoint(x: rect.midX - size.width / 2, y: rect.midY - size.height / 2),
           withAttributes: attrs)
NSGraphicsContext.restoreGraphicsState()
guard let data = bitmap.representation(using: NSBitmapImageRep.FileType.png, properties: [:]) else {
    fatalError("Cannot encode Beta icon")
}
try data.write(to: url, options: Data.WritingOptions.atomic)
"""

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
        with tempfile.TemporaryDirectory() as t:
            script = Path(t) / "Badge.swift"
            script.write_text(SWIFT)
            subprocess.run(["swift", str(script), str(icon)], check=True)
    print(f"Prepared {name} ({beta}), StoreKit {beta}.removeads; test ads only.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--app", choices=APPS, required=True)
    parser.add_argument("--root", type=Path, required=True)
    args = parser.parse_args()
    prepare(args.root.resolve(), args.app)
