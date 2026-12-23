"""Update only the version and SHA-256 fields from published NetMaster assets."""
import hashlib
import subprocess
import json
import re
import sys
from pathlib import Path

path = Path("Casks/netmaster.rb")
text = path.read_text()
pattern = r"(\d+)\.(\d+)\.(\d+)(?:-beta\.([1-9]\d?))?"


def rank(version):
    major, minor, patch, beta = re.fullmatch(pattern, version).groups()
    return int(major), int(minor), int(patch), int(beta or 100)


current = re.search(r'^  version "([^"]+)"$', text, re.M)[1]
releases = {}
for page in json.load(sys.stdin):
    for release in page:
        tag = release["tag_name"]
        if release["draft"] or not re.fullmatch("macos-v" + pattern, tag):
            continue
        version = tag[7:]
        if release["prerelease"] != ("-beta." in version):
            continue
        releases[version] = release
latest = max(releases, key=rank)
if rank(latest) < rank(current):
    sys.exit("Refusing to downgrade")
assets = {a["name"]: a for a in releases[latest]["assets"]}
text = text.replace(f'version "{current}"', f'version "{latest}"')
for arch, cpu in (("arm64", "arm"), ("x86_64", "intel")):
    name = f"NetMaster-macOS-{arch}.dmg"
    asset = assets[name]
    digest = asset.get("digest") or ""
    url = f"https://github.com/bo-qian/NetMaster/releases/download/macos-v{latest}/{name}"
    if (asset["browser_download_url"] != url or asset["state"] != "uploaded"
            or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest)):
        sys.exit("Invalid asset " + name)

# Keep the independent release checks above. Both architectures now compile
# the same pinned source tree with their local Apple toolchain.
if current != latest:
    url = f"https://codeload.github.com/bo-qian/NetMaster/tar.gz/refs/tags/macos-v{latest}"
    archive = subprocess.check_output([
        "curl", "--proto", "=https", "--fail", "--silent", "--show-error",
        "--max-time", "120", "--retry", "2", "--max-filesize", "52428800", url,
    ])
    digest = hashlib.sha256(archive).hexdigest()
    text, count = re.subn(r'^  sha256 "[0-9a-f]{64}"$', f'  sha256 "{digest}"', text, flags=re.M)
    if count != 1:
        sys.exit("Invalid source cask layout")
    path.write_text(text)
print(latest)
