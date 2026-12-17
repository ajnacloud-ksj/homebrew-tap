class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/a6/ac/0b1604e2f9254ec287b1368799aee7dbea0b04facbf6bed4bbd423a35427/ibex_cli-0.1.1-py3-none-any.whl", using: :nounzip
  version "0.1.1"
  sha256 "9d8b8fc2ade9daa7a2cb9fb8ea854bc13a78d8cf792f387a1fbefccbb96a1c23"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.1.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
