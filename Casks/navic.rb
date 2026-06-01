cask "navic" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0"
  sha256 arm:   "287366a164607c0c2a61d41cf3df9d1339e8060019c452e612d1a75af555845e",
         intel: "f8d48aa76396dbacbcc2b7d1aa05710e639a0ae240299601cac60938d0ec91c1"

  url "https://github.com/artp1ay/Navic/releases/download/v#{version}/Navic-#{version}-#{arch}.dmg"
  name "Navic"
  desc "Menu bar widget for Navidrome now playing"
  homepage "https://github.com/artp1ay/Navic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Navic.app"

  zap trash: [
    "~/Library/Application Support/Navic",
    "~/Library/Caches/com.freakware.navic",
    "~/Library/HTTPStorages/com.freakware.navic",
    "~/Library/Preferences/com.freakware.navic.plist",
    "~/Library/Saved Application State/com.freakware.navic.savedState",
  ]

  caveats do
    <<~EOS
      Navic 1.0 is currently distributed unsigned. macOS may require you to
      confirm the first launch in System Settings > Privacy & Security.
    EOS
  end
end
