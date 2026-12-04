cask "peiltrail" do
  version "0.4.0"
  sha256 "9ef55344ab6f415fac2c5acebaf0eb33bc9a6a28026d9a28c5ba7cc51abc2cdb"

  url "https://github.com/Gidrono/PeilTrail/releases/download/v#{version}/PeilTrail.zip"
  name "PeilTrail"
  desc "Pixel-square cursor trail with colour palettes, shown while holding Cmd"
  homepage "https://github.com/Gidrono/PeilTrail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "PeilTrail.app"

  uninstall quit: "com.gidrono.peiltrail"

  zap trash: [
    "~/Library/Preferences/com.gidrono.paletrail.plist",
    "~/Library/Preferences/com.gidrono.peiltrail.plist",
  ]
end
