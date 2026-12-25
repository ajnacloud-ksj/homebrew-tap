class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/b4/31/1dddafaab01019b135c69017125a9e87b48bbd8637e52e496b05882200f0/ibex_cli-0.10.1-py3-none-any.whl", using: :nounzip
  version "0.10.1"
  sha256 "eac07a36467f39b507c2998aad34810e4db3dd9f3e7b0d3d162d1c061c0e01d2"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.10.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
