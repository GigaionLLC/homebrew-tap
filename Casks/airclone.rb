cask "airclone" do
  version "1.4.2"
  sha256 "95b592a23208a0ad177d15f98fd8e847e5e8ed858786ec1d9dde1dee1f9cfb02"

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
