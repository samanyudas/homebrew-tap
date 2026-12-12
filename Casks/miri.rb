cask "miri" do
  arch arm: "arm64"

  version "0.1.3"
  sha256 "895404291b9216b3a1ab7fd77f1f0d56a1ab3c8a3c21064d2d17c18b0e117b21"

  url "https://releases.miriwm.app/v#{version}/Miri-#{version}.dmg"
  name "Miri"
  desc "Native macOS scrolling window manager"
  homepage "https://miriwm.app"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Miri.app"

  uninstall quit: "io.github.samanyudas.miri"

  zap trash: [
    "~/Library/Application Support/Miri",
    "~/Library/Preferences/io.github.samanyudas.miri.plist",
  ]
end
