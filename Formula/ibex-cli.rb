class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/7c/7d/71017d1df27d143ce546d5601838ad8c06bd03cc45bcf691a1305a8b555c/ibex_cli-0.10.0-py3-none-any.whl", using: :nounzip
  version "0.10.0"
  sha256 "4a8460ad3d6bd2fac0ce166393c64437d00b5bd1c4ad9abf7e467dc2d660a49e"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.10.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
