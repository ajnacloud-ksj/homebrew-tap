class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/72/c5/390e0a19b5b83dcdf9f6ad7b4117b8cfb6437475312219dabd5760b5ce7d/ibex_cli-0.3.1-py3-none-any.whl", using: :nounzip
  version "0.3.1"
  sha256 "e2e04e94d7559e2254271393c0cb7dfa7065e87f707b7b52dd974cf8ad37aa61"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.3.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
