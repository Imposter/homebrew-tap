cask "wingman" do
  version "1.0.1"
  sha256 "74075290897f64d6e0a41227e00590f8b400df1a96fb923eab5e0fbc9d0d6a9f"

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
