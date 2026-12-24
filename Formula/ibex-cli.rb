class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/f6/8f/906b623c3e8f6f4b6f02fc03806dd8ac7eff8322e7ce032e98b1ff82ef0d/ibex_cli-0.8.1-py3-none-any.whl", using: :nounzip
  version "0.8.1"
  sha256 "b446029bc65641521c9867b76184d9607a4720403035bb5e0474baf6c77f0525"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.8.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
