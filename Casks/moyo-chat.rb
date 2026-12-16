cask "moyo-chat" do
  version "0.100.0"
  sha256 "0904f020b09ab148677bd82ae2638ea3f883b9c02096ec17df17ee3f04dcaa17"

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
