cask "counterscroll" do
  version "0.1.0"
  sha256 "6e95b21a47c9fafc5e8d1274c48a3cee08d6552ce5ac94a795c414da1471ea27"

  url "https://github.com/dmmulroy/counterscroll/releases/download/v#{version}/counterscroll-macos-arm64.zip"
  name "Counterscroll"
  desc "Traditional scrolling for the mouse wheel, natural for the trackpad"
  homepage "https://github.com/dmmulroy/counterscroll"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Counterscroll.app"

  uninstall quit: "dev.mulroy.counterscroll"

  zap trash: "~/Library/Containers/dev.mulroy.counterscroll"

  caveats <<~EOS
    Counterscroll has no Apple certificate, so macOS stops it the first time. Open
      System Settings > Privacy & Security
    and click "Open Anyway". The app then says which permission it needs.

    After each update, remove it from the Accessibility list with "-" (System & App
    Protection Override on macOS 27.3 or later) and allow it again.
  EOS
end
