class Urakle < Formula
  desc "Local browser UI for running and chatting with AI coding agent CLIs (Claude Code, Codex, agy)"
  homepage "https://github.com/zkareemz/urakle"
  url "https://github.com/zkareemz/urakle/releases/download/v0.1.0/urakle-0.1.0.tgz"
  sha256 "6f2cd8105d22182ee0e6eac51b35b6ca49726059406b7415e5aee520c49e01e5"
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
