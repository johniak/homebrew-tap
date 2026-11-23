class Reviewonator < Formula
  desc "Local human-in-the-loop interface for AI-generated GitHub pull request reviews"
  homepage "https://github.com/johniak/reviewonator"
  version "0.14.1"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.14.1/reviewonator-darwin-arm64.tar.gz"
      sha256 "27b6b465a36feb842d8c082e6b89e9963da44a93c4009898466a636bc71411f6"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.14.1/reviewonator-darwin-x64.tar.gz"
      sha256 "b7c237b1578c492444feda20d913612a46acb879a6ab23eb89455237ee951ea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.14.1/reviewonator-linux-arm64.tar.gz"
      sha256 "74a64b017976f80292a7b88b7ad550cabe7adde95ed72d8c0008b633e23b10d9"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.14.1/reviewonator-linux-x64.tar.gz"
      sha256 "bcd9a15e597a746cd961359e9115e211d6c3a92db079c093b79ceba622c07f16"
    end
  end

  def install
    bin.install "reviewonator"
  end

  def caveats
    <<~EOS
      Run `#{opt_bin}/reviewonator setup` to install the Reviewonator skill for Claude Code or Codex.
      The full path runs this installation even when another reviewonator comes first on your PATH.
    EOS
  end

  test do
    assert_match "Reviewonator #{version}", shell_output("#{bin}/reviewonator --version")
  end
end
