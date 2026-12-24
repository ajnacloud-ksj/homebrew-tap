class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/86/81/f41788df7527afadada2c91f2808f25086d22d4d224807bb46b6dc4c7c32/ibex_cli-0.5.0-py3-none-any.whl", using: :nounzip
  version "0.5.0"
  sha256 "3241cc525a9663ed6050d9729489883162e07b2fc5288bf84442c7562fc4570c"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.5.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
