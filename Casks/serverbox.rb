cask "serverbox" do
  version :latest
  sha256 :no_check

  url "https://github.com/lollipopkit/flutter_server_box/releases/latest/download/ServerBox_macos_universal.dmg"
  name "ServerBox"
  desc "App for monitoring server status with SSH terminal, SFTP, Container management"
  homepage "https://github.com/lollipopkit/flutter_server_box"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "ServerBox.app"

  zap trash: [
    "~/Library/Application Support/ServerBox",
    "~/Library/Caches/com.lollipopkit.toolbox",
    "~/Library/Preferences/com.lollipopkit.toolbox.plist",
    "~/Library/Saved Application State/com.lollipopkit.toolbox.savedState",
  ]
end