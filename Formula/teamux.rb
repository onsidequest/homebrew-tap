class Teamux < Formula
  desc "Run teams of AI coding agents in tmux with a pixel-art TUI"
  homepage "https://github.com/onsidequest/homebrew-tap"
  url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.4/teamux-0.1.4.arm64_monterey.bottle.tar.gz"
  version "0.1.4"
  sha256 "e50b3f7e1d24f8bfe0f8c7bc91f2eb5b46ba254dc7d22cea83d1fdf21c363b44"
  license :cannot_represent

  bottle do
    root_url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "e50b3f7e1d24f8bfe0f8c7bc91f2eb5b46ba254dc7d22cea83d1fdf21c363b44"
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
      The first run of teamux adds three skills to ~/.claude/skills (teamux, teamux-report,
      teamux-korean) so Claude can manage teams, write reports and proofread Korean.
      To turn this off, run: teamux install-skill --off
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teamux --version")
  end
end
