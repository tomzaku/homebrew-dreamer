cask "dreamer-notes" do
  version "2026.12.17"
  sha256 "47b5673a19b8b7ff974a4f58619e3b49f2f360d1e344d8841650c3deddaef724"

  url "https://github.com/tomzaku/homebrew-dreamer/releases/download/v#{version}/Dreamer-Notes-#{version}.zip"
  name "Dreamer Notes"
  desc "Notes, focus timer and on-device call transcripts"
  homepage "https://d.trile.site/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  # It updates itself from these releases (Updater.swift); Homebrew leaves it to.
  auto_updates true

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
