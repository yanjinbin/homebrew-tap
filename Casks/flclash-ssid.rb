cask "flclash-ssid" do
  version "0.9.5,2026120502"

  name "FlClash"
  desc "Proxy client with Wi-Fi SSID mode rules"
  homepage "https://github.com/yanjinbin/FlClash-SSID"

  on_arm do
    sha256 "1b027fa06d2174e66782aae75e9e8274c3b8a46f7995f4cfba5d79bae12fe70a"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120502/FlClash-0.9.5-macos-arm64.dmg"
  end

  on_intel do
    sha256 "b0bc3492ed176a7ea62b02727332885a2fe813a3d3a460474363b9807eb66e34"
    url "https://github.com/yanjinbin/FlClash-SSID/releases/download/ssid-0.9.5-2026120502/FlClash-0.9.5-macos-amd64.dmg"
  end

  conflicts_with cask: "flclash"

  app "FlClash.app"

  caveats <<~EOS
    This build is ad-hoc signed, not notarized. If macOS refuses to open it:
      xattr -dr com.apple.quarantine /Applications/FlClash.app
  EOS
end
