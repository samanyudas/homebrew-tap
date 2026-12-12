cask "miri" do
  arch arm: "arm64"

  version "0.1.2"
  sha256 "66fee0d5649f3086b40bbcd1ca8c18e399c5bff37b52a7acfc6c383e98739258"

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
