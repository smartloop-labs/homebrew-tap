class Tapetum < Formula
  desc "Local AI without the hardware: Docent's agent on a managed cloud GPU"
  homepage "https://tapetum.dev"
  url "https://github.com/smartloop-labs/tapetum/archive/refs/tags/v0.3.5.tar.gz"
  sha256 "c480f1fc8dddae5608a81af3695e2e13ba704b95d97303012a8eae9e895d14ad"
  license "Apache-2.0"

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
      tapetum needs Docent on this machine:
        curl -fsSL https://smartloop.ai/install | sh

      Then: tapetum login, tapetum up (or tapetum up l4), and run docent.
      The sandbox and GPU box are billed to your smartloop account;
      tapetum down when you're done.
    EOS
  end

  test do
    assert_match "tapetum up", shell_output("#{bin}/tapetum help")
  end
end
