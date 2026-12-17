cask "voca" do
  version "2026.12.17.2"
  sha256 "42a7a84435a16af60f22ce717ccf1470c6ab00a0dd4bb79f895275ba51cf2f30"

  url "https://github.com/tomzaku/homebrew-dreamer/releases/download/voca-v#{version}/Voca-#{version}.zip"
  name "Voca"
  desc "Look up words, improve your writing and practise English from any app"
  homepage "https://v.trile.site/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  # It updates itself from these releases (Updater.swift); Homebrew leaves it to.
  auto_updates true

  app "Voca.app"

  # The app isn't signed by Apple: without this, macOS refuses to open it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Voca.app"]
  end

  uninstall quit: "site.trile.voca.mac"

  zap trash: [
    "~/Library/Caches/site.trile.voca.mac",
    "~/Library/Preferences/site.trile.voca.mac.plist",
    "~/Library/WebKit/site.trile.voca.mac",
  ]
end
