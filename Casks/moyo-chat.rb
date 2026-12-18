cask "moyo-chat" do
  version "0.101.2"
  sha256 "f42363782111b0d1b07dea959a0d347d0b8bc4a6052ade0db06bd483e917c972"

  url "https://moyo.cloud/Moyo-Chat-#{version}-macos-aarch64.dmg"
  name "Moyo Chat"
  desc "Fast, end-to-end encrypted chat app that keeps working when its servers are down"
  homepage "https://moyo.cloud/"

  livecheck do
    url "https://moyo.cloud/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Moyo Chat.app"
end
