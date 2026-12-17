cask "moyo-chat" do
  version "0.100.1"
  sha256 "cf63482717088d5770bd02bc107c3525115a26d97115c08266b4d87ddc1c530e"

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
