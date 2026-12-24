class Urakle < Formula
  desc "Local browser UI for running and chatting with AI coding agent CLIs (Claude Code, Codex, agy, OpenCode)"
  homepage "https://github.com/zkareemz/urakle"
  url "https://github.com/zkareemz/urakle/releases/download/v0.5.11/urakle-0.5.11.tgz"
  sha256 "9b40b79aeecad0e7f99f035209c4c588dcfa441d56a2b66642fec3682dc5a0a9"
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
