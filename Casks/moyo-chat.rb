cask "moyo-chat" do
  version "0.101.0"
  sha256 "285ae5413cc139f6a76d87623151291a229cfb39508ee4467d6e81a16b5c606b"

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
