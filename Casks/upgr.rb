cask "upgr" do
  version "0.2.2"
  sha256 "669f1227852a9ccd70b2ddf1b52af4b5688a94efe3fad30c17311ca0e34c6528"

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
