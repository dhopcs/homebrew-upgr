cask "upgr" do
  version "0.2.0"
  sha256 "26d4a111fd2aadc0aeaf8dff9b9471b4e93dec5b9994f4223a9f8e782d2cb210"

  url "https://github.com/dhopcs/upgr/releases/download/v#{version}/upgr-universal-apple-darwin.dmg"
  name "upgr"
  desc "One frontend for every package manager: upgrade, search, install and remove from a CLI or a GUI"
  homepage "https://github.com/dhopcs/upgr"

  depends_on macos: ">= :big_sur"
  conflicts_with formula: "upgr"

  app "upgr.app"
  binary "#{appdir}/upgr.app/Contents/MacOS/upgr"

  uninstall launchctl: "org.dhopcs.upgr",
            quit:      "org.dhopcs.upgr"

  zap trash: [
    "~/Library/Application Support/upgr",
    "~/Library/LaunchAgents/org.dhopcs.upgr.plist",
  ]
end
