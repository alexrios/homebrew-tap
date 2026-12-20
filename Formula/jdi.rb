# Template rendered by .github/workflows/release.yml; SHA-256 placeholders are populated per tag.
class Jdi < Formula
  desc "Just Do it! - fast desktop launcher"
  homepage "https://github.com/alexrios/justdoit"
  version "0.1.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-arm64"
      sha256 "7b5f335eb337d66e5ba46212f588b3f346fcc79c03f38480168f5a4751bf609b"
    else
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-amd64"
      sha256 "abb3fd90d7b80e0fe8728111bda27b227748039e0e12f682772f68d44fb1ab97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-linux-arm64"
      sha256 "7a6024c8adb7d938ee33447941e54c9c577fc113484ceed2fbf4aafc9369e9e6"
    elsif Hardware::CPU.intel?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-linux-amd64"
      sha256 "4895116f1ab345749dd6ae57bd20d1489a8335820195e05e9cc5e055830dc103"
    end
  end

  def install
    bin.install Dir["jdi-*"].first => "jdi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jdi version")
  end
end
