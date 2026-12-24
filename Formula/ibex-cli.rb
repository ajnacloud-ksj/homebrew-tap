class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/05/a0/2a096cc96c1ac688b513190a2a24a40335dfff63b0a68b88620dd803b132/ibex_cli-0.7.1-py3-none-any.whl", using: :nounzip
  version "0.7.1"
  sha256 "ce98c66351a1069de1544a2137032cc30aead56a31acc09b853a1ac21d61d80e"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.7.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
