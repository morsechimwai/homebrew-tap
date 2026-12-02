cask "berrystat" do
  # ponytail: :latest follows the site's Download button, so a release needs no change here. Before sending this to
  # homebrew/cask, pin version + sha256 to BerryStat-<version>.dmg and add a :sparkle livecheck on /appcast.xml.
  version :latest
  sha256 :no_check

  url "https://downloads.berrystat.com/BerryStat.dmg"
  name "BerryStat"
  desc "Menu bar monitor that slows busy background apps when memory runs short"
  homepage "https://berrystat.com/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BerryStat.app"

  zap trash: [
    "~/Library/Caches/com.morsechimwai.berrystat",
    "~/Library/HTTPStorages/com.morsechimwai.berrystat",
    "~/Library/Preferences/com.morsechimwai.berrystat.plist",
  ]
end
