class Urakle < Formula
  desc "Local browser UI for running and chatting with AI coding agent CLIs (Claude Code, Codex, agy)"
  homepage "https://github.com/zkareemz/urakle"
  url "https://github.com/zkareemz/urakle/releases/download/v0.5.8/urakle-0.5.8.tgz"
  sha256 "cb0cb8cc79fecde2e1db461fa094ba883c460ff56c6eb0be68b23170d5d1bb5d"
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
