class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/5d/52/99de187706a56b00c3b26b5a05ebce8328ec251896c3b9644e4920404825/ibex_cli-0.13.1-py3-none-any.whl", using: :nounzip
  version "0.13.1"
  sha256 "0d50f0840cb28897582d50f8007ff59fc46f66b7c814655064d2850fa4598965"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.13.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
