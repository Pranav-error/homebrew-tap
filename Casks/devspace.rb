cask "devspace" do
  version "0.1.0"
  sha256 "c934387d2abab4142c589112835ab2b4f02cbf4d53978efec451740832c6205f"

  url "https://github.com/Pranav-error/DevSpace/releases/download/v#{version}/DevSpace_#{version}_aarch64.dmg"
  name "DevSpace"
  desc "Menu-bar app for live RAM and disk usage, with dev-space cleanup"
  homepage "https://github.com/Pranav-error/DevSpace"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "DevSpace.app"

  zap trash: [
    "~/.devspace",
    "~/Library/Application Support/com.saipranav.devspace",
    "~/Library/Caches/com.saipranav.devspace",
    "~/Library/Preferences/com.saipranav.devspace.plist",
    "~/Library/Saved Application State/com.saipranav.devspace.savedState",
  ]
end
