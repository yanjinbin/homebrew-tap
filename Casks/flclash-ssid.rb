cask "flclash-ssid" do
  version "0.9.5,2026120301"

  name "FlClash"
  desc "Proxy client with Wi-Fi SSID mode rules"
  homepage "https://github.com/yanjinbin/FlClash-SSID"

  on_arm do
    sha256 "dfabb992cb3c3fb30238a1480619f77c4206d1048f24ad7f2c3d2997208c08f1"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120301/FlClash-0.9.5-macos-arm64.dmg"
  end

  on_intel do
    sha256 "618c455b5831d365d6482c76cad24a7f7c2c2de56e0a0faef42b6a7f664740ac"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120301/FlClash-0.9.5-macos-amd64.dmg"
  end

  conflicts_with cask: "flclash"

  app "FlClash.app"

  caveats <<~EOS
    This build is ad-hoc signed, not notarized. If macOS refuses to open it:
      xattr -dr com.apple.quarantine /Applications/FlClash.app
  EOS
end
