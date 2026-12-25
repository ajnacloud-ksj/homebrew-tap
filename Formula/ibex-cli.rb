class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/69/db/82afddc830567ccda5dcb5e466ca5e42aba5f1e0f280b924246f51d92dc9/ibex_cli-0.14.0-py3-none-any.whl", using: :nounzip
  version "0.14.0"
  sha256 "cdf15a419fff876a7615f8065501c840dac4fadc8ef01355351f1707134e9ae0"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.14.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
