cask "airclone" do
  version "1.4.1"
  sha256 "1e7078162f4e7ca28ede4d1ea399fd6f31f4f84ec06d462566f08a63f60369fb"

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
