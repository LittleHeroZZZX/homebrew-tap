cask "tether" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "1ffb9afd3c03882bf1ca49339163daf9ff5d14eeaf2e39a3e275a27ad64bc5b8",
         intel: "826c9dcdb6f5e9467a2d6cea00ae2f4386766c255b5521d80f3bd9cf7304e0e4"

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
