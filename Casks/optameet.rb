cask "optameet" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "69be6b61f500410860d165ddf47b2abf9337e9a342acccd1a4ccdb78416aea00",
         intel: "0d8d8d9ca0e2dc4b884752f35041b9aa814d23b87c558cd7378418ecd10dc3c7"

  url "https://optanik.com/static/downloads/OptaMeet-#{version}-#{arch}.zip"
  name "OptaMeet"
  desc "Video meetings with recording, captions and AI transcripts"
  homepage "https://optameet.com/"

  livecheck do
    url "https://optanik.com/static/downloads/optameet-desktop.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "OptaMeet.app"

  zap trash: [
    "~/Library/Application Support/OptaMeet",
    "~/Library/Caches/com.optanik.optameet",
    "~/Library/Preferences/com.optanik.optameet.plist",
    "~/Library/Saved Application State/com.optanik.optameet.savedState",
  ]
end
