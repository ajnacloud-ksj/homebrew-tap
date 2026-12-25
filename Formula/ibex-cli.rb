class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/3c/50/acce1a3cbc6f470a78c4d0b933732f70f9f323ac08cf9262edddbc77e459/ibex_cli-0.11.0-py3-none-any.whl", using: :nounzip
  version "0.11.0"
  sha256 "730ccc2d78b7f5b15f9eb7bd4a6afe03202e900df1d14cf847f11bc8ec89c3da"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.11.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
