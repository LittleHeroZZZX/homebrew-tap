cask "tether" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "db31b7b8ed211a55b102a0affc209a0700506163e97668035fc03c1fc01dd1cd",
         intel: "c8a24c04f675c3792dbb9dab800602f8ce062d1125a3c3aa3b55b9c75e3ab662"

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
