cask "optanik" do
  arch arm: "arm64", intel: "x64"

  version "1.0.10"
  sha256 arm:   "701da75e95acdeb831bdeb2f03cca4ed097bf24f1bfc7bb5e641b5476e740ce2",
         intel: "c2fc8f0fc49c81e2d9e394121ff7978fe618650e2833bc4c26c4e2164b87a622"

  url "https://optanik.com/static/downloads/Optanik-#{version}-#{arch}.zip"
  name "Optanik"
  desc "RMM and remote desktop for Windows, Linux and macOS computers"
  homepage "https://optanik.com/"

  livecheck do
    url "https://optanik.com/static/downloads/optanik-desktop.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Optanik.app"

  zap trash: [
    "~/Library/Application Support/Optanik",
    "~/Library/Caches/com.optanik.desktop",
    "~/Library/Preferences/com.optanik.desktop.plist",
    "~/Library/Saved Application State/com.optanik.desktop.savedState",
  ]
end
