cask "flclash-ssid" do
  version "0.9.5,2026120802"

  name "FlClash"
  desc "Proxy client with Wi-Fi SSID mode rules"
  homepage "https://github.com/yanjinbin/FlClash-SSID"

  on_arm do
    sha256 "e9df3ee4c1605a0ecd72aaccc1d3dcd71c82cdec5c3b1d79106256ba4163790d"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120802/FlClash-0.9.5-macos-arm64.dmg"
  end

  on_intel do
    sha256 "e94c08965c4c8ea26e351edacc5ae64adf775c13df3f3b38056dcaa521e09ebb"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120802/FlClash-0.9.5-macos-amd64.dmg"
  end

  conflicts_with cask: "flclash"

  app "FlClash.app"

  caveats <<~EOS
    This build is ad-hoc signed, not notarized. If macOS refuses to open it:
      xattr -dr com.apple.quarantine /Applications/FlClash.app
  EOS
end
