class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/e8/57/c8510ad1b68de0083c24db194d995cf4cf91c4c8bb2bf4c125abff86f40a/ibex_cli-0.6.0-py3-none-any.whl", using: :nounzip
  version "0.6.0"
  sha256 "219454c7d5a4a14ec0dffd6155c39c5091e8bbc41607a3d05f9b9e2fcf9ef3aa"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.6.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
