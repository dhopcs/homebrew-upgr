cask "upgr" do
  version "0.1.0"
  sha256 "a5fa18f7d9d6a35036c3e833c020f3493d7c7ad3255a5c5313f6b73385356e12"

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
