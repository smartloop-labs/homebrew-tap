class Warp < Formula
  desc "Run Docent's agent on a cloud GPU and use it from your machine as if local"
  homepage "https://github.com/smartloop-labs/warp"
  url "https://github.com/smartloop-labs/warp/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "cb4bfc4067998897bda498ee36d3be89fa5989aa36c3d2fa1f332cbcf8828b7b"
  license "BUSL-1.1"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", "--no-audit", "--no-fund"
    end
    # WARP_HOME: a path that survives `brew upgrade` (the docent wrapper records it).
    (bin/"warp").write_env_script libexec/"bin/warp", WARP_HOME: opt_libexec
  end

  def caveats
    <<~EOS
      warp also needs, on this machine:
        - the Luxor CLI, signed in: https://app.luxor.ai
        - Docent: curl -fsSL https://smartloop.ai/install | sh
      gpushed is installed on first `warp up` if it's missing.

      Then: warp up   (or GPUSHED_PLAN=a100 warp up), and run docent.
    EOS
  end

  test do
    assert_match "warp up", shell_output("#{bin}/warp help")
  end
end
