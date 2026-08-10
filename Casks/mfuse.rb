cask "mfuse" do
  version "1.0.15"
  sha256 "ad5f3cc14d23d2fc3a352d2df442d2a4107b0b0c38571687a47d19774caf26dd"

  url "https://github.com/lollipopkit/mfuse/releases/download/v#{version}/MFuse-#{version}.dmg"
  name "MFuse"
  desc "Mount remote storage in Finder through File Provider"
  homepage "https://github.com/lollipopkit/mfuse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MFuse.app"

  zap trash: [
    "~/Library/Containers/com.lollipopkit.mfuse",
    "~/Library/Containers/com.lollipopkit.mfuse.provider",
    "~/Library/Group Containers/group.com.lollipopkit.mfuse.shared",
    "~/Library/Preferences/com.lollipopkit.mfuse.plist",
    "~/Library/Preferences/group.com.lollipopkit.mfuse.shared.plist",
  ]
end
