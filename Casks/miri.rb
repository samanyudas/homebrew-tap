cask "miri" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "324bb7ee35363193e21bf9eef384cd13f79e7f758c4bd4059032951f4ae14780"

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
