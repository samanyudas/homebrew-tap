cask "miri" do
  arch arm: "arm64"

  version "0.1.1"
  sha256 "9cc6133e29c55b1b644102dcfe1095adbcd0260b4ec14b7e4a3325f30c383887"

  url "https://github.com/samanyudas/miri/releases/download/v#{version}/Miri-#{version}.dmg"
  name "Miri"
  desc "Native macOS scrolling window manager"
  homepage "https://github.com/samanyudas/miri"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Miri.app"

  zap trash: [
    "~/Library/Application Support/Miri",
    "~/Library/Preferences/io.github.samanyudas.miri.plist",
  ]
end
