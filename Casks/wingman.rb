cask "wingman" do
  version "1.1.0"
  sha256 "cbf6726ce704c34df3cc00defca7d9a667436865fa1adfcba8b5a34ad54ce711"

  url "https://github.com/Imposter/wingman/releases/download/v#{version}/Wingman-#{version}.dmg"
  name "Wingman"
  desc "Zone-based window manager for ultrawide displays, with Spaces support"
  homepage "https://github.com/Imposter/wingman"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Wingman.app"

  uninstall quit: "app.wingman.Wingman"

  zap trash: [
    "~/Library/Application Support/Wingman",
    "~/Library/Preferences/app.wingman.Wingman.plist",
  ]

  caveats <<~EOS
    Wingman moves windows with the Accessibility API. After the first launch,
    allow it under System Settings → Privacy & Security → Accessibility.

    If the release isn't notarized, macOS says it "could not verify Wingman"
    the first time: click Done, then Open Anyway in Privacy & Security.
  EOS
end
