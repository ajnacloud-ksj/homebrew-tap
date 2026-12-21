class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/6a/1d/ca8d40b67080d0d74c4e0b8d420743021871300b4324b466cd1abdcde1a3/ibex_cli-0.2.0-py3-none-any.whl", using: :nounzip
  version "0.2.0"
  sha256 "7545b6da05c008a28a0a092e31cc6892aa817ea64377c7f53522a7d9b7e8cdc4"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.2.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
