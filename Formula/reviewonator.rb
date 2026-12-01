class Reviewonator < Formula
  desc "Local human-in-the-loop interface for AI code reviews on GitHub and GitLab"
  homepage "https://github.com/johniak/reviewonator"
  version "0.15.0"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.0/reviewonator-darwin-arm64.tar.gz"
      sha256 "080e1aee333bc1908bbc3f0ec5a0a9271f42f84f4f98fb0fa8d7035337edf24c"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.0/reviewonator-darwin-x64.tar.gz"
      sha256 "f469eaa8af5f30d5f169304a2e2b9c548b86e3c30c40b85042bf850f8e7e3b90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.0/reviewonator-linux-arm64.tar.gz"
      sha256 "4a554d03cba620f074e6f716cf3895705bb8d7432c1c1626739c8228866b94ab"
    end
    on_intel do
      url "https://github.com/johniak/reviewonator/releases/download/v0.15.0/reviewonator-linux-x64.tar.gz"
      sha256 "f8aa0691a5c9a5a8a1b779be2722baa6b6617021e9ecc99af061054c203b5257"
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
