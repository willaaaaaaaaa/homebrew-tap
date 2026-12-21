cask "bipara" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "604b7d7eeb244d5a3fa48d4a65abbb14993fdf0b1efa7eb9a2c058e46a2f787b",
         intel: "0b61f5b180734779497ca58194ba4dfec68895eead342752d8fb4afcd229df97"

  url "https://github.com/willaaaaaaaaa/bipara/releases/download/v#{version}/Bipara-#{version}-#{arch}.dmg"
  name "Bipara"
  desc "LLM-powered English-Chinese translation and bilingual reading app"
  homepage "https://github.com/willaaaaaaaaa/bipara"

  depends_on macos: :sonoma

  app "Bipara.app"

  zap trash: [
    "~/Library/Caches/dev.bipara.Bipara",
    "~/Library/HTTPStorages/dev.bipara.Bipara",
    "~/Library/Preferences/dev.bipara.Bipara.plist",
    "~/Library/Saved Application State/dev.bipara.Bipara.savedState",
  ]

  caveats <<~EOS
    Bipara releases are currently ad-hoc signed and not notarized by Apple.
    On first launch, if macOS blocks the app because it cannot verify the developer,
    open System Settings -> Privacy & Security and click Open Anyway.
  EOS
end
