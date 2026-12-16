"""Generate an Ibex formula only for a stable release from the expected PyPI publisher."""

import json
import re
import urllib.error
import urllib.request
from pathlib import Path

PUBLISHER = {
    "kind": "GitHub",
    "repository": "ajnacloud-ksj/ajna-cloud-sdk",
    "workflow": "ibex-cli-publish.yml",
    "environment": "ibex-cli-pypi",
}


def fetch(url):
    with urllib.request.urlopen(url, timeout=20) as response:
        return json.load(response)


def formula(data, lookup=fetch):
    v = data["info"]["version"]
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", v):
        return None
    name = f"ibex_cli-{v}-py3-none-any.whl"
    [wheel] = [w for w in data["urls"] if w["filename"] == name and not w["yanked"]]
    url = wheel["url"]
    digest = wheel["digests"]["sha256"]
    if not re.fullmatch(
        r"https://files\.pythonhosted\.org/packages/[a-f0-9/]+/" + re.escape(name), url
    ) or not re.fullmatch("[a-f0-9]{64}", digest):
        raise ValueError("Unexpected wheel URL or SHA256")
    provenance = lookup(f"https://pypi.org/integrity/ibex-cli/{v}/{name}/provenance")
    if not any(
        b["publisher"] == PUBLISHER and b.get("attestations")
        for b in provenance["attestation_bundles"]
    ):
        raise ValueError("Unexpected PyPI publisher")
    return f'''class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "{url}", using: :nounzip
  version "{v}"
  sha256 "{digest}"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"{name}"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/ibex --version")
  end
end
'''


def main():
    try:
        data = fetch("https://pypi.org/pypi/ibex-cli/json")
    except urllib.error.HTTPError as exc:
        if exc.code == 404:
            print("Waiting for first PyPI release")
            return
        raise
    result = formula(data)
    if result:
        path = Path("Formula/ibex-cli.rb")
        path.parent.mkdir(exist_ok=True)
        path.write_text(result)


if __name__ == "__main__":
    main()
