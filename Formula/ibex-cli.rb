class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/78/5a/e25b39e534bc4e97d2789339ae4c49dec658183c85573f7903311260ad12/ibex_cli-0.9.0-py3-none-any.whl", using: :nounzip
  version "0.9.0"
  sha256 "5f728c5d129d38fcf0345385f6cc97d3d1829b58064de939a41d0f18f29e3a62"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.9.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
