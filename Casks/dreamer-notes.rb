cask "dreamer-notes" do
  version "2026.12.08"
  sha256 "fb354e532f6108f57ad267b7006aa6f77837f5e61c72b09c59279b1a7ce612a9"

  url "https://github.com/tomzaku/homebrew-dreamer/releases/download/v#{version}/Dreamer-Notes-#{version}.zip"
  name "Dreamer Notes"
  desc "Notes, focus timer and on-device call transcripts"
  homepage "https://d.trile.site/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Dreamer Notes.app"

  # The app isn't signed by Apple: without this, macOS refuses to open it the first time.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Dreamer Notes.app"]
  end

  uninstall quit: "site.trile.dreamer.notes"

  zap trash: [
    "~/Library/Application Support/Dreamer Notes",
    "~/Library/Preferences/site.trile.dreamer.notes.plist",
    "~/Library/WebKit/site.trile.dreamer.notes",
    "~/Library/Caches/site.trile.dreamer.notes",
  ]
end
