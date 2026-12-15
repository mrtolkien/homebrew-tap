cask "moyo-chat" do
  version "0.20.4"
  sha256 "d58f86a111438d057f2ddd08cb5cee3379483615aaf3c7bde0870bda2b9c9291"

  url "https://moyo.tolki.dev/Moyo-Chat-#{version}-macos-aarch64.dmg"
  name "Moyo Chat"
  desc "Fast, end-to-end encrypted chat app that keeps working when its servers are down"
  homepage "https://moyo.tolki.dev/"

  livecheck do
    url "https://moyo.tolki.dev/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Moyo Chat.app"
end
