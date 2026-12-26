cask "airclone" do
  version "1.3.0"
  sha256 "293c8ee0abeb47a5a13c1388517718e0d60e46e9c292569548674f08903858a9"

  url "https://github.com/GigaionLLC/Airclone/releases/download/v#{version}/airclone-macos.dmg",
      verified: "github.com/GigaionLLC/Airclone/"
  name "Airclone"
  desc "File manager for cloud storage, powered by rclone"
  homepage "https://airclone.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Airclone.app"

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
