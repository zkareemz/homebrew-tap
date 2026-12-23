class Urakle < Formula
  desc "Local browser UI for running and chatting with AI coding agent CLIs (Claude Code, Codex, agy)"
  homepage "https://github.com/zkareemz/urakle"
  url "https://github.com/zkareemz/urakle/releases/download/v0.5.0/urakle-0.5.0.tgz"
  sha256 "2a463414396c50939147988b49f1da87fd77eac80ac056d6b16ac7e42d228e35"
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
