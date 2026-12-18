cask "optanik-keyring" do
  arch arm: "arm64", intel: "x64"

  version "1.0.8"
  sha256 arm:   "bf837ac123b7ab5978d68313cd15e2e76042137c13c96282d5a25fcdec6859bb",
         intel: "9a2bd22953ccaade9d39bc0487e06bcaa8947d99f02517a26a73b64b701016cd"

  url "https://optanik.com/static/downloads/OptanikKeyring-#{version}-#{arch}.zip"
  name "Optanik Keyring"
  desc "Team password manager for IT teams and MSPs"
  homepage "https://optanikkeyring.com/"

  livecheck do
    url "https://optanik.com/static/downloads/optanik-keyring-desktop.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Optanik Keyring.app"

  zap trash: [
    "~/Library/Application Support/Optanik Keyring",
    "~/Library/Caches/com.optanik.keyring",
    "~/Library/Preferences/com.optanik.keyring.plist",
    "~/Library/Saved Application State/com.optanik.keyring.savedState",
  ]
end
