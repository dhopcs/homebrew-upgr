cask "upgr" do
  version "0.2.1"
  sha256 "828ec2d97f66913cfa223a80bead8b74d917550e1ba6673f89c6e59dbc4aa1c0"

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
