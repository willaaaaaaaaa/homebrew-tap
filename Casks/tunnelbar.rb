cask "tunnelbar" do
  version "1.1.0"
  sha256 "8d08ae9d3c447f54985506e8b746d348131ff84b5d8eb357520457d92a467e8f"

  url "https://github.com/willaaaaaaaaa/TunnelBar/releases/download/v#{version}/TunnelBar-#{version}-universal-macos.zip"
  name "TunnelBar"
  desc "Native macOS menu bar manager for SSH local port-forwarding tunnels"
  homepage "https://github.com/willaaaaaaaaa/TunnelBar"

  depends_on macos: :sonoma

  app "TunnelBar.app"
  binary "#{appdir}/TunnelBar.app/Contents/MacOS/TunnelBar", target: "tunnelbar"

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
