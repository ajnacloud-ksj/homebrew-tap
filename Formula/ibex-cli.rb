class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/39/ef/917d8b458483b082f760e5ce9c61657943e5fa9127c7dd41314ddfca0540/ibex_cli-0.12.0-py3-none-any.whl", using: :nounzip
  version "0.12.0"
  sha256 "8ce0dbc5efffbca9ec0525dafd368b978c40e12deb39d007a68485035df4a13f"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.12.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
