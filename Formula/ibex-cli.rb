class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/4a/cc/ccf325e9f6ebf14d9581777747e29b38f80132f4c489ac00cdf5b31c7f98/ibex_cli-0.7.0-py3-none-any.whl", using: :nounzip
  version "0.7.0"
  sha256 "f9f90eef20f643a0091bec32a3ea10b9f2476964f3c59420ec29ca5494232424"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.7.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
