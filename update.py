#!/usr/bin/env python3
"""Write Formula/ from the newest releases. Needs gh, signed in (GH_TOKEN in Actions).

Every file is downloaded, checked with `gh attestation verify` to be built by its
repository's release workflow from that release's tag, and hashed here."""

import hashlib
import json
import pathlib
import re
import subprocess
import sys
import tempfile

PROGRAMS = {
    "allrouter": ("AllRouter", "Run coding agents on local models, with overflow to the cloud"),
    "burstyrouter": ("BurstyRouter", "Local-first model router for coding agents, on AllRouter's code"),
}

FORMULA = """\
class {repo_class} < Formula
  desc "{desc}"
  homepage "https://github.com/Lore-Hex/{repo}"
  version "{version}"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "{base}_darwin_arm64.tar.gz"
      sha256 "{darwin_arm64}"
    end
    on_intel do
      url "{base}_darwin_amd64.tar.gz"
      sha256 "{darwin_amd64}"
    end
  end

  on_linux do
    on_arm do
      url "{base}_linux_arm64.tar.gz"
      sha256 "{linux_arm64}"
    end
    on_intel do
      url "{base}_linux_amd64.tar.gz"
      sha256 "{linux_amd64}"
    end
  end

  def install
    bin.install "{name}"
  end

  test do
    assert_equal "v#{{version}}", shell_output("#{{bin}}/{name} -version").strip
  end
end
"""


def gh(*args: str) -> str:
    return subprocess.run(["gh", *args], check=True, stdout=subprocess.PIPE, text=True).stdout


def formula(name: str) -> str:
    repo, desc = PROGRAMS[name]
    slug = f"Lore-Hex/{repo}"
    tag = json.loads(gh("release", "view", "--repo", slug, "--json", "tagName"))["tagName"]
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        sys.exit(f"{slug}: {tag!r} is no version")
    version = tag.removeprefix("v")
    sums = {}
    with tempfile.TemporaryDirectory() as folder:
        gh("release", "download", tag, "--repo", slug, "--dir", folder, "--pattern", "*.tar.gz")
        for system in ("darwin_arm64", "darwin_amd64", "linux_arm64", "linux_amd64"):
            file = pathlib.Path(folder, f"{name}_{version}_{system}.tar.gz")
            gh("attestation", "verify", str(file), "--repo", slug, "--source-ref", f"refs/tags/{tag}",
               "--signer-workflow", f"{slug}/.github/workflows/release.yml")
            sums[system] = hashlib.sha256(file.read_bytes()).hexdigest()
    return FORMULA.format(repo=repo, repo_class=name.capitalize(), name=name, desc=desc, version=version,
                          base=f"https://github.com/{slug}/releases/download/{tag}/{name}_{version}", **sums)


if __name__ == "__main__":
    formulas = {name: formula(name) for name in PROGRAMS}  # all of them, or no change
    for name, text in formulas.items():
        pathlib.Path(__file__).with_name("Formula").joinpath(f"{name}.rb").write_text(text)
