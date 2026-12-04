class Reviewonator < Formula
  desc "Local human-in-the-loop interface for AI code reviews on GitHub and GitLab"
  homepage "https://github.com/johniak/reviewonator"
  version "0.15.2"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.2/reviewonator-darwin-arm64.tar.gz"
      sha256 "86f657d1ea747e34f618e52d433aefd36e70012dcac87779f1bae18bfb70bef6"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.2/reviewonator-darwin-x64.tar.gz"
      sha256 "8db6f23b6ed2b8617c2810ddcd502d224fd936f4062368bdcb321aaa2b4d1216"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.2/reviewonator-linux-arm64.tar.gz"
      sha256 "bedcd4f8528fa1f5823c1e683174613cbce083ccd3225a16e9e4aa0b42b1de79"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.2/reviewonator-linux-x64.tar.gz"
      sha256 "5242b65e803b954309bc4e6974fbf7db9bc08eff87752b265f37e823dfb074c0"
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
