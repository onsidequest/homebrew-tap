class Teamux < Formula
  desc "Run teams of AI coding agents in tmux with a pixel-art TUI"
  homepage "https://github.com/onsidequest/homebrew-tap"
  url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.3/teamux-0.1.3.arm64_monterey.bottle.tar.gz"
  version "0.1.3"
  sha256 "df0fdfa5b58e95a2149cc19439f98dbc560f731a8ced42818e9a73d0cf1bc876"
  license :cannot_represent

  bottle do
    root_url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "df0fdfa5b58e95a2149cc19439f98dbc560f731a8ced42818e9a73d0cf1bc876"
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
      The first run of teamux adds a skill to ~/.claude/skills/teamux so Claude can manage teams.
      To turn this off, run: teamux install-skill --off
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teamux --version")
  end
end
