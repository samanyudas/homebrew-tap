cask "miri" do
  arch arm: "arm64"

  version "0.1.4"
  sha256 "810ecfa54c74efc4b4d4dd683bf1a014c8b39bf01124f04b35cef22fce120e3c"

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
