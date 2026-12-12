cask "mujo" do
  version "0.1.0"

  on_linux do
    on_intel do
      sha256 "656c42cc43a4e241df28652efcda6b90c9de7a6a55997be3c51146b0f2fa17ee"
      url "https://github.com/alexrios/mujo/releases/download/v#{version}/mujo_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "bad3fea3bb3bc37a05cc973850c7d2b56a56934ef70227166ee647f8d9a4274a"
      url "https://github.com/alexrios/mujo/releases/download/v#{version}/mujo_#{version}_linux_arm64.tar.gz"
    end
  end

  name "mujo"
  desc "Ephemeral Linux workspaces and immutable portable checkpoints for parallel coding agents"
  homepage "https://github.com/alexrios/mujo"

  binary "mujo"
end
