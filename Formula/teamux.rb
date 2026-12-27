class Teamux < Formula
  desc "Run teams of AI coding agents in tmux with a pixel-art TUI"
  homepage "https://github.com/onsidequest/homebrew-tap"
  url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.2/teamux-0.1.2.arm64_monterey.bottle.tar.gz"
  version "0.1.2"
  sha256 "491d0b2b3f4c73a37a87a6cb2ef3fa8e8ee87fe549c2d1c1567823564eb87cca"
  license :cannot_represent

  bottle do
    root_url "https://github.com/onsidequest/homebrew-tap/releases/download/teamux-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "491d0b2b3f4c73a37a87a6cb2ef3fa8e8ee87fe549c2d1c1567823564eb87cca"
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
