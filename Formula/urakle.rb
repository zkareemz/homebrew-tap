class Urakle < Formula
  desc "Local browser UI for running and chatting with AI coding agent CLIs (Claude Code, Codex, agy)"
  homepage "https://github.com/zkareemz/urakle"
  url "https://github.com/zkareemz/urakle/releases/download/v0.5.1/urakle-0.5.1.tgz"
  sha256 "eff16d82dc3381d77c203c16bac23cc4c848faa2fd854cb545cf857da7734f97"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"urakle").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" --disable-warning=ExperimentalWarning "#{libexec}/apps/server/bin/urakle.js" "$@"
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/urakle --version").strip
  end
end
