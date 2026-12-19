cask "moyo-chat" do
  version "0.103.1"
  sha256 "f2917e3fea522e68bb1548813031c2047e47ec80a92f640047cce02df46efa4a"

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

  # `moyo-chat` runs the launcher that the app carries (`moyo-chat try` opens a test window of an extension's folder), through
  # `sh`: the same script as Moyo writes on Linux and Windows (`ui/app/native/src/try_mode/command.rs`).
  postflight do
    launcher = "#{appdir}/Moyo Chat.app/Contents/Resources/nsh/assets/@moyo-app-native/try/moyo-chat"
    command = "#{HOMEBREW_PREFIX}/bin/moyo-chat"
    # Only a missing command, or one that Moyo wrote: never a link or another program of that name.
    ours = File.file?(command) && !File.symlink?(command) && (File.read(command).include?("written by Moyo Chat") rescue false)
    if !File.exist?(command) && !File.symlink?(command) || ours
      File.write(command, "#!/bin/sh\n# Moyo Chat's command, written by Moyo Chat.\nexec sh \"#{launcher}\" \"$@\"\n")
      FileUtils.chmod(0o755, command)
    end
  end

  uninstall_postflight do
    command = "#{HOMEBREW_PREFIX}/bin/moyo-chat"
    if File.file?(command) && !File.symlink?(command) && (File.read(command).include?("written by Moyo Chat") rescue false)
      FileUtils.rm_f(command)
    end
  end
end
