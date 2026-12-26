"""Set the cask to the newest final release of Airclone.

The checksum in SHA256SUMS of the release and the one GitHub worked out itself
have to be the same. Changes nothing when the cask is up to date.
"""
import json
import os
import re
import sys
import urllib.request

API = "https://api.github.com/repos/GigaionLLC/Airclone/releases/latest"
FILE = "airclone-macos.dmg"
CASK = os.path.join(os.path.dirname(__file__), "..", "Casks", "airclone.rb")


def get(url: str) -> bytes:
    request = urllib.request.Request(url)
    token = os.environ.get("GITHUB_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        request.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(request, timeout=60) as answer:
        return answer.read()


def updated(cask: str, version: str, sha256: str) -> str:
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        raise ValueError(f"not a final version: {version!r}")
    if not re.fullmatch(r"[0-9a-f]{64}", sha256):
        raise ValueError("not a SHA-256")
    old = re.search(r'(?m)^  version "(\d+)\.(\d+)\.(\d+)"$', cask)
    if tuple(map(int, version.split("."))) < tuple(map(int, old.groups())):
        raise ValueError(f"{version} is older than what the cask has")
    cask = re.sub(r'(?m)^  version ".*"$', f'  version "{version}"', cask, count=1)
    return re.sub(r'(?m)^  sha256 ".*"$', f'  sha256 "{sha256}"', cask, count=1)


def main() -> int:
    release = json.loads(get(API))
    if release["draft"] or release["prerelease"]:
        raise ValueError("the newest release is not final")
    assets = {a["name"]: a for a in release["assets"]}
    if FILE not in assets or "SHA256SUMS" not in assets:
        print("The release has no Mac file yet. Next time.")
        return 0
    sums = get(assets["SHA256SUMS"]["browser_download_url"]).decode()
    listed = re.search(rf"(?m)^([0-9a-f]{{64}}) [ *]{re.escape(FILE)}$", sums)
    if not listed or assets[FILE]["digest"] != f"sha256:{listed[1]}":
        raise ValueError(f"the checksums of {FILE} do not agree")
    with open(CASK, encoding="utf-8") as f:
        before = f.read()
    after = updated(before, release["tag_name"].removeprefix("v"), listed[1])
    if after == before:
        print("Up to date.")
        return 0
    with open(CASK, "w", encoding="utf-8", newline="\n") as f:
        f.write(after)
    print(f"Now {release['tag_name']}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
