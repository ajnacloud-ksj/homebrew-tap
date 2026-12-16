class IbexCli < Formula
  desc "Run an app on a personal developer branch"
  homepage "https://pypi.org/project/ibex-cli/"
  url "https://files.pythonhosted.org/packages/08/bd/d91c56e774c35155f16545c4615e0bd5a89a6cc9cb67b7ad9d0459beb066/ibex_cli-0.1.0-py3-none-any.whl", using: :nounzip
  version "0.1.0"
  sha256 "453b48e497a590a16eefbcabe3af81b168bc2cbc246a57128080ed873b66267e"

  depends_on "python@3.12"

  def install
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "--isolated", "install",
           "--only-binary=:all:", buildpath/"ibex_cli-0.1.0-py3-none-any.whl"
    bin.install_symlink libexec/"bin/ibex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ibex --version")
  end
end
