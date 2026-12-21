cask "tandemdiff" do
  version "0.2.0"
  sha256 "f76fe3857d836ca7907d8952a29d21e17d1fe702e43d0b8db3ddb2f663dc7fce"

  url "https://github.com/willaaaaaaaaa/TandemDiff/releases/download/v#{version}/TandemDiff-#{version}-universal-macos.zip"
  name "TandemDiff"
  desc "Native macOS app for two-way comparison and selective editing of local folders and text files"
  homepage "https://github.com/willaaaaaaaaa/TandemDiff"

  depends_on macos: :sonoma

  app "TandemDiff.app"

  zap trash: [
    "~/Library/Application Support/MarginDiff",
    "~/Library/Preferences/org.margindiff.app.plist",
    "~/Library/Saved Application State/org.margindiff.app.savedState",
  ]

  caveats <<~EOS
    TandemDiff releases are currently ad hoc signed and not notarized by Apple.
    On first launch, if macOS blocks the app because it cannot verify the developer,
    open System Settings -> Privacy & Security and click Open Anyway.
  EOS
end
