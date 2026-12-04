class Reviewonator < Formula
  desc "Local human-in-the-loop interface for AI code reviews on GitHub and GitLab"
  homepage "https://github.com/johniak/reviewonator"
  version "0.15.1"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.1/reviewonator-darwin-arm64.tar.gz"
      sha256 "54f1f99edf55aba7ac59fba78cd980564ec11575a8c63d83bb91cdf5e0900c91"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.1/reviewonator-darwin-x64.tar.gz"
      sha256 "7bdbb6043e77eaaf9122e74ce597c8e27b6d613c9d3a8fd26a78022277c6a0d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.1/reviewonator-linux-arm64.tar.gz"
      sha256 "66db70898d6a9a71909cf2b64e27c098f8205818f44462098bfb00db100d520a"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.1/reviewonator-linux-x64.tar.gz"
      sha256 "4cedc3a804cc2f422228cb61d4b7d4e212966b222d8a3ab7a2dc6633b58bc81e"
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
