cask "lampblack" do
  version "1.0.0"
  sha256 "2758c0967f8496c72bd05974bcf137bf10d88285be049f3c8a039dbd065e72be"

  url "https://github.com/Wodiom/Lampblack/releases/download/v#{version}/Lampblack.dmg"
  name "Lampblack"
  desc "Dark icons for the apps that don't ship one"
  homepage "https://wodiom.com/lampblack/"

  auto_updates true
  depends_on macos: :tahoe

  app "Lampblack.app"

  zap trash: [
    "~/Library/Application Support/com.wodiom.lampblack",
    "~/Library/Caches/com.wodiom.lampblack",
    "~/Library/Preferences/com.wodiom.lampblack.plist",
  ]
end
