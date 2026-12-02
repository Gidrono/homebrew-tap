cask "peiltrail" do
  version "0.3.0"
  sha256 "b0979eea9caa256db2a8e04986bd9f8ebabc1acec6875ca0e1a51faab6edc5fd"

  url "https://github.com/Gidrono/PeilTrail/releases/download/v#{version}/PeilTrail.zip"
  name "PeilTrail"
  desc "Pixel-square cursor trail with 23 colour palettes, shown while holding Cmd"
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
