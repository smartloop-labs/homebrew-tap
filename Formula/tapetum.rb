class Tapetum < Formula
  desc "Run Docent's agent on a cloud GPU and use it from your machine as if local"
  homepage "https://smartloop-labs.github.io/tapetum/"
  url "https://github.com/smartloop-labs/tapetum/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000" # TODO: v0.3.0 tarball
  license "BUSL-1.1"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", "--no-audit", "--no-fund"
    end
    # TAPETUM_HOME: a path that survives `brew upgrade` (the docent wrapper records it).
    (bin/"tapetum").write_env_script libexec/"bin/tapetum", TAPETUM_HOME: opt_libexec
  end

  def caveats
    <<~EOS
      tapetum also needs, on this machine:
        - the Luxor CLI, signed in: https://app.luxor.ai
        - Docent: curl -fsSL https://smartloop.ai/install | sh

      Then: tapetum up   (or tapetum up a100), and run docent.
    EOS
  end

  test do
    assert_match "tapetum up", shell_output("#{bin}/tapetum help")
  end
end
