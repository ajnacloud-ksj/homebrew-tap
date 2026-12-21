# Ibex Homebrew tap

After the first stable PyPI release, install with `brew install ajnacloud-ksj/tap/ibex-cli`.
Update with `brew update && brew upgrade ibex-cli`.

The scheduled workflow checks every hour (GitHub may start a scheduled run late). To pick up a release at once, run the workflow by hand: `gh workflow run update.yml -R ajnacloud-ksj/homebrew-tap`. It requires the expected PyPI publisher metadata and a non-yanked stable universal wheel. Homebrew verifies the wheel checksum. Python dependencies are resolved from PyPI at install time.
