cask "optanik-ticketing" do
  arch arm: "arm64", intel: "x64"

  version "1.1.2"
  sha256 arm:   "ea75bfbb8481a5fb6dac62ae070efa28be2c46760b730ff782617af92ae6c5f8",
         intel: "88c54757bc29bd5d3374357d7c7233309c95b7e4237a0119d7fc88dbe86afd22"

  url "https://optanik.com/static/downloads/OptanikTicketing-#{version}-#{arch}.zip"
  name "Optanik Ticketing"
  desc "Help desk and ticketing for IT teams and MSPs"
  homepage "https://optaniksupport.com/"

  livecheck do
    url "https://optanik.com/static/downloads/optanik-ticketing-desktop.json"
    strategy :json do |json|
      json.dig("mac", "version")
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Optanik Ticketing.app"

  zap trash: [
    "~/Library/Application Support/Optanik Ticketing",
    "~/Library/Caches/com.optanik.ticketing",
    "~/Library/Preferences/com.optanik.ticketing.plist",
    "~/Library/Saved Application State/com.optanik.ticketing.savedState",
  ]
end
