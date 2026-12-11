cask "viaduct" do
  version "2.0.0"
  sha256 "b3ce0f58341d3172726571b8c23a7449984e94393a1006252ed2e0663f925402"

  url "https://github.com/Wodiom/Viaduct-app/releases/download/v#{version}/Viaduct.dmg"
  name "Viaduct"
  desc "Converts Chrome extensions to native Safari extensions"
  homepage "https://wodiom.com/viaduct/"

  auto_updates true
  depends_on macos: :ventura

  app "Viaduct.app"

  zap trash: [
    "~/Library/Application Support/Viaduct",
    "~/Library/Caches/com.magicelk235.viaduct",
    "~/Library/Preferences/com.magicelk235.viaduct.plist",
    "~/Library/Saved Application State/com.magicelk235.viaduct.savedState",
  ]
end
