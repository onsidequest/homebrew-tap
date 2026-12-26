class Teamux < Formula
  desc "Run teams of AI coding agents in tmux with a pixel-art TUI"
  homepage "https://github.com/onsidequest/homebrew-tap"
  url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.1/teamux-0.1.1.arm64_monterey.bottle.tar.gz"
  version "0.1.1"
  sha256 "5c40aa4e6af7ebcd38c6d6877c7a38d898b79a81da4f1f2d02e3d8a2bd363097"
  license :cannot_represent

  bottle do
    root_url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "5c40aa4e6af7ebcd38c6d6877c7a38d898b79a81da4f1f2d02e3d8a2bd363097"
  end

  depends_on arch: :arm64
  depends_on :macos
  depends_on "tmux"

  # Only prebuilt bottles are published. This runs when a source build is forced.
  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~EOS
      Claude Code must be installed and logged in: https://code.claude.com
      To let Claude manage teams for you, run: teamux install-skill
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teamux --version")
  end
end
