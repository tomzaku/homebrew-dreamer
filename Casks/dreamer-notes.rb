cask "dreamer-notes" do
  version "2026.12.09.2"
  sha256 "b52348ff929941c3c1abc913beaee51e8c40a647949dae395aa067be4b0cda92"

  url "https://github.com/tomzaku/homebrew-dreamer/releases/download/v#{version}/Dreamer-Notes-#{version}.zip"
  name "Dreamer Notes"
  desc "Notes, focus timer and on-device call transcripts"
  homepage "https://d.trile.site/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dreamer Notes.app"

  # The app isn't signed by Apple: without this, macOS refuses to open it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Dreamer Notes.app"]
  end

  uninstall quit: "site.trile.dreamer.notes"

  zap trash: [
    "~/Library/Application Support/Dreamer Notes",
    "~/Library/Caches/site.trile.dreamer.notes",
    "~/Library/Preferences/site.trile.dreamer.notes.plist",
    "~/Library/WebKit/site.trile.dreamer.notes",
  ]
end
