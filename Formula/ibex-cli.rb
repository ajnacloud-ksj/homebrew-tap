class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/52/74/9dfb9045cb407b206e51c11b0bf9dd00d95b6bec4294569a57673b84e10f/ibex_cli-0.15.0-py3-none-any.whl", using: :nounzip
  version "0.15.0"
  sha256 "0b144ab418c6fa3174aba1cc2a0253f7505bc3edd34001a123053bf725f5e8d3"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.15.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
