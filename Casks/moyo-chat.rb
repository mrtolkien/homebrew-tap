cask "moyo-chat" do
  version "0.100.2"
  sha256 "7e9c215db4fd8750889a6528174fc6ea1c557ae1da9ee48f30269175e953e6b2"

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
