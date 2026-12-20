cask "tunnelbar" do
  version "1.0.0"
  sha256 "63b2d2af478d9e47220b2f906eb6803d81bcb25451bfc8d2511f288aaf993bc8"

  url "https://github.com/willaaaaaaaaa/TunnelBar/releases/download/v#{version}/TunnelBar-#{version}-universal-macos.zip"
  name "TunnelBar"
  desc "Native macOS menu bar manager for SSH local port-forwarding tunnels"
  homepage "https://github.com/willaaaaaaaaa/TunnelBar"

  depends_on macos: ">= :sonoma"

  app "TunnelBar.app"

  zap trash: [
    "~/.tunnelbar",
    "~/Library/Preferences/io.github.willaaaaaaaaa.TunnelBar.plist",
  ]

  caveats <<~EOS
    TunnelBar releases are currently ad hoc signed and not notarized by Apple.
    On first launch, if macOS blocks the app because it cannot verify the developer,
    open System Settings -> Privacy & Security and click Open Anyway.
  EOS
end
