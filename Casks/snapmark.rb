cask "snapmark" do
  version "1.0.0"
  sha256 "a74ad66b2cfe82a6f0427460e80e377afa6f3480a80707418fcb5075002ba0be"

  url "https://github.com/Imposter/snapmark/releases/download/v#{version}/SnapMark-#{version}.dmg"
  name "SnapMark"
  desc "Native screenshot and markup tool in the spirit of Flameshot"
  homepage "https://github.com/Imposter/snapmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "SnapMark.app"

  uninstall quit: "app.snapmark.SnapMark"

  zap trash: [
    "~/Library/Preferences/app.snapmark.SnapMark.plist",
    "~/Library/Saved Application State/app.snapmark.SnapMark.savedState",
  ]

  caveats <<~EOS
    SnapMark is not notarized yet. If macOS says it can't be opened,
    right-click SnapMark in Applications and choose Open, once.

    Then allow it under System Settings → Privacy & Security →
    Screen & System Audio Recording, and press ⇧⌘2 to capture.
  EOS
end
