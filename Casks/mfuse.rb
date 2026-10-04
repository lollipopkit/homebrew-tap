cask "mfuse" do
  version "1.0.28"
  sha256 "cbfb37611d54fbec8bc3fe78f5a0983b4f4dfc1c80fdab197f3f1c5716072a6f"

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
