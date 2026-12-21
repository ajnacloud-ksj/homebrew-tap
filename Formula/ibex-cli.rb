class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/20/5a/6a392a9a73d127d6b8785b349afe198b56dcb271ea54c0048f85a01ba07a/ibex_cli-0.3.0-py3-none-any.whl", using: :nounzip
  version "0.3.0"
  sha256 "fd27e8817bc589b28402d258526786abd0b04c601471da50b9cf84f58b242956"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.3.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
