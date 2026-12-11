cask "lavaduct" do
  version "1.0.0"
  sha256 "2443519a3d1f0b4dc193cfd0c8320732e4be09abc8e5a8923cfe32bcb8aa6b3f"

  url "https://github.com/Wodiom/Lavaduct-app/releases/download/v#{version}/Lavaduct.dmg"
  name "Lavaduct"
  desc "Converts Chrome extensions into Firefox add-ons and keeps them installed"
  homepage "https://wodiom.com/lavaduct/"

  auto_updates true
  depends_on macos: :ventura

  app "Lavaduct.app"

  zap trash: [
    "~/Library/Application Support/lavaduct",
    "~/Library/Caches/com.wodiom.lavaduct",
    "~/Library/Preferences/com.wodiom.lavaduct.plist",
  ]
end
