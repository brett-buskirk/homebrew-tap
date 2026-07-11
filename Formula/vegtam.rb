# Homebrew formula for vegtam — the wanderer.
# On each vegtam release, bump `url` (new tag) and `sha256` (new tarball checksum);
# recompute the checksum from the release tarball with `shasum -a 256 <file>`.
# (The release workflow in the vegtam repo automates this via a bump PR.)
class Vegtam < Formula
  desc "Wanderer — a pocket CLI for whatever repo you're standing in"
  homepage "https://github.com/brett-buskirk/vegtam"
  url "https://github.com/brett-buskirk/vegtam/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "3ba9b5ee886b7bfa8c5e1000066fd774ab96c73a8695d4d2c14d28fd433265f9"
  license "MIT"

  def install
    bin.install "vegtam"
  end

  def caveats
    <<~EOS
      vegtam needs `git` (already on macOS and most Linux). For the GitHub-backed
      views and --json output, also install:
        brew install gh jq
    EOS
  end

  test do
    assert_match "vegtam #{version}", shell_output("#{bin}/vegtam --version")
  end
end
