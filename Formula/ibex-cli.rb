class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/11/91/46b18391e2bc99adc2c63d7643edbcda6a8217b1a8ca1789706036f797d3/ibex_cli-0.13.0-py3-none-any.whl", using: :nounzip
  version "0.13.0"
  sha256 "2c21b6713a9c334e7eb41decf13c1be0fdf5e28d6dd3ddd0c5e96274424343dc"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.13.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
