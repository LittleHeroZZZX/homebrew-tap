cask "tether" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "09e9f459ea8cf8ad672563fd9dab47c6894aeaa79cd4a544549d44095f716808",
         intel: "260871a80b5da118e11f37dc1a4a31f91f9f26e51f4bf2c737021b80ab83791d"

  url "https://github.com/LittleHeroZZZX/Tether/releases/download/v#{version}/Tether_#{version}_#{arch}.dmg",
      verified: "github.com/LittleHeroZZZX/Tether/"
  name "Tether"
  desc "macOS task & AI coding session orchestrator for Codex and Antigravity"
  homepage "https://github.com/LittleHeroZZZX/Tether"

  depends_on macos: ">= :sonoma"

  app "Tether.app"
  binary "#{appdir}/Tether.app/Contents/Helpers/tether"
  binary "#{appdir}/Tether.app/Contents/Helpers/tether-ctl"
  binary "#{appdir}/Tether.app/Contents/Helpers/tether-mcp"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Tether.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Tether",
    "~/Library/Preferences/com.tether.app.plist",
    "~/Library/Saved Application State/com.tether.app.savedState",
  ]
end
