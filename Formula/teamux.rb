class Teamux < Formula
  desc "Run teams of AI coding agents in tmux with a pixel-art TUI"
  homepage "https://github.com/onsidequest/homebrew-tap"
  url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.0/teamux-0.1.0.arm64_monterey.bottle.tar.gz"
  version "0.1.0"
  sha256 "1fc9b0a0364ed9606e1ecdad58e09ac577d68c78e6a8cd96730f8a814f75db92"
  license :cannot_represent

  bottle do
    root_url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "1fc9b0a0364ed9606e1ecdad58e09ac577d68c78e6a8cd96730f8a814f75db92"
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
