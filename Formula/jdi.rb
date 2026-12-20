class Jdi < Formula
  desc "Just Do it! - fast desktop launcher"
  homepage "https://github.com/alexrios/justdoit"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-arm64"
      sha256 "852df1a04a8c5c1684067739b950d58e0a4cedc225a9c14c43ea584e5f89067c"
    else
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-darwin-amd64"
      sha256 "d6050e8970fcaa417b122a0431395aa5135cec9a5ca50e6f55f3aa92026c3d65"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/alexrios/justdoit/releases/download/v#{version}/jdi-linux-amd64"
      sha256 "f2de2ae5b3dde894d9dcaa0f6b6f2c457d5691d5a22a91f3c479be48e03bf6d8"
    end
  end

  def install
    bin.install Dir["jdi-*"].first => "jdi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jdi version")
  end
end
