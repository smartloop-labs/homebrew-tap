class Nearbox < Formula
  desc "Run Docent's agent on a cloud GPU and use it from your machine as if local"
  homepage "https://github.com/smartloop-labs/nearbox"
  url "https://github.com/smartloop-labs/nearbox/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000" # TODO: v0.2.0 tarball
  license "BUSL-1.1"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", "--no-audit", "--no-fund"
    end
    # NEARBOX_HOME: a path that survives `brew upgrade` (the docent wrapper records it).
    (bin/"nearbox").write_env_script libexec/"bin/nearbox", NEARBOX_HOME: opt_libexec
    # The old name, for scripts and habits from before the rename.
    bin.install_symlink "nearbox" => "warp"
  end

  def caveats
    <<~EOS
      nearbox (formerly warp) also needs, on this machine:
        - the Luxor CLI, signed in: https://app.luxor.ai
        - Docent: curl -fsSL https://smartloop.ai/install | sh
      gpushed is installed on first `nearbox up` if it's missing.

      Then: nearbox up   (or GPUSHED_PLAN=a100 nearbox up), and run docent.
    EOS
  end

  test do
    assert_match "nearbox up", shell_output("#{bin}/nearbox help")
  end
end
