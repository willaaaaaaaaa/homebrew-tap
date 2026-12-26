cask "tunnelbar" do
  version "1.1.1"
  sha256 "2ad55cc36c54fe5edc79510f889d3dec18fa9fb3aa2ac0088dc5867d6bb86268"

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
