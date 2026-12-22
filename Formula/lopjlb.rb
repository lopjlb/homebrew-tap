# frozen_string_literal: true

# Homebrew formula for the lopjlb CLI (REST client).
# Tap mirror: packaging/homebrew-tap → github.com/lopjlb/homebrew-tap
#
#   brew tap lopjlb/tap https://github.com/lopjlb/homebrew-tap
#   brew install lopjlb/tap/lopjlb
#
# After each PyPI release, update `url` + `sha256` (see homebrew-tap-bump.yml).

class Lopjlb < Formula
  desc "LOPJLB quantitative equity research CLI (REST over www.lopjlb.com/bff/api)"
  homepage "https://www.lopjlb.com/developers"
  url "https://files.pythonhosted.org/packages/7b/3b/031005fb10f129e7d1c3e91930349d3c917cfde178b06fef458cc947b8d4/lopjlb-0.1.9.tar.gz"
  sha256 "90d7b439e1b17d7418141f7fb480e5a321bb4a0cb4d73f0205873445d76b874e"
  license "LicenseRef-LOPJLB-Proprietary"
  version "0.1.9"

  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    venv = libexec/"venv"
    system python, "-m", "venv", venv
    system venv/"bin/pip", "install", "--upgrade", "pip"
    system venv/"bin/pip", "install", "lopjlb==#{version}"
    bin.install_symlink venv/"bin/lopjlb"
  end

  test do
    output = shell_output("#{bin}/lopjlb doctor")
    assert_match "surfaces", output
    assert_match "REST", output
  end

  def caveats
    <<~EOS
      lopjlb is a REST client. MCP is a separate host surface, on every plan:
        https://www.lopjlb.com/mcp (sign in with your LOPJLB account)
      Free research needs no API key: lopjlb ticker AAPL
      Agent skill: npx skills add lopjlb/lopjlb-skill
      Agent claim (AuthKit): https://www.lopjlb.com/auth.md · lopjlb auth claim
      Enterprise REST: export LOPJLB_API_KEY=… && lopjlb export signals --out signals.csv
    EOS
  end
end
