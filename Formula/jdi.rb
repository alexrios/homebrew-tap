# Template rendered by .github/workflows/release.yml; SHA-256 placeholders are populated per tag.
class Jdi < Formula
  desc "Just Do it! - fast desktop launcher"
  homepage "https://github.com/alexrios/justdoit"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-arm64"
      sha256 "a1ae15e9a68fde1b40e7994b6f387df85182b1f32d81bcc3dcae48007b032a84"
    else
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-amd64"
      sha256 "c511da5b8e2c63e26627133320d81f39aafa2e52c18dfd089040e5c67940a3a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-linux-arm64"
      sha256 "53b3f8072f1ed697072b6d4636add8e5d74c211084a85e4cd3ef712948e4749a"
    elsif Hardware::CPU.intel?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-linux-amd64"
      sha256 "a1e78e9c59943c4c04b41da51c8293e050760bf5ff7e47cb80ae7ef4e3b6d9fd"
    end
  end

  def install
    bin.install Dir["jdi-*"].first => "jdi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jdi version")
  end
end
