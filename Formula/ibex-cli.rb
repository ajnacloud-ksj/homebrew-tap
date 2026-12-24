class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/2b/0e/dbcb8d39bd64653e9f5be111e6725d877d85afa26e36f6fe19cca3edaee9/ibex_cli-0.8.0-py3-none-any.whl", using: :nounzip
  version "0.8.0"
  sha256 "950a868f608ffebc7d1dbdeeba9697f6cbdb02782eb66c3d6ac03487b65ebe70"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.8.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
