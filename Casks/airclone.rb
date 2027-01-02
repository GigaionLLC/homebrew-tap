cask "airclone" do
  version "1.5.0"
  sha256 "583342072dd2fb996502d9eeb2c67c73de4e8b1ffc30a20673c6c77dadb6611c"

  url "https://github.com/GigaionLLC/Airclone/releases/download/v#{version}/airclone-macos.dmg"
  name "Airclone"
  desc "File manager for cloud storage, powered by rclone"
  homepage "https://airclone.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Airclone.app"
  binary "#{appdir}/Airclone.app/Contents/MacOS/airclone-cli"

  uninstall quit: "com.gigaionllc.airclone"

  # Never the rclone config: other programs use it too.
  zap trash: [
    "~/Library/Application Support/com.gigaionllc.airclone",
    "~/Library/Caches/com.gigaionllc.airclone",
    "~/Library/HTTPStorages/com.gigaionllc.airclone",
    "~/Library/Preferences/com.gigaionllc.airclone.plist",
    "~/Library/Saved Application State/com.gigaionllc.airclone.savedState",
  ]
end
