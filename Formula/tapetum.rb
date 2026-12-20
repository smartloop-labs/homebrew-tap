class Tapetum < Formula
  desc "Local AI without the hardware: Docent's agent on a managed cloud GPU"
  homepage "https://tapetum.dev"
  url "https://github.com/smartloop-labs/tapetum/archive/refs/tags/v0.5.4.tar.gz"
  sha256 "ca2ca929d49887b2e07da6a831507e27a4528fce184af97164c3c5533b505c80"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "npm", "ci", "--omit=dev", "--no-audit", "--no-fund"
    end
    # TAPETUM_HOME: a path that survives `brew upgrade` (the docent wrapper records it).
    (bin/"tapetum").write_env_script libexec/"bin/tapetum", TAPETUM_HOME: opt_libexec
    # t5m: the dashboard by its short name (tapetum: t, five letters, m).
    bin.install_symlink bin/"tapetum" => "t5m"
  end

  def caveats
    <<~EOS
      tapetum needs Docent on this machine:
        curl -fsSL https://smartloop.ai/install | sh

      Then: tapetum login, tapetum up (or tapetum up l4), and run docent.
      t5m opens the dashboard: your models, logs and API, k9s-style.
      The sandbox and GPU box are billed to your smartloop account;
      tapetum down when you're done.
    EOS
  end

  test do
    assert_match "tapetum up", shell_output("#{bin}/tapetum help")
    assert_match "tapetum up", shell_output("#{bin}/t5m help")
  end
end
