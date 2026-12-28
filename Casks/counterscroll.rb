cask "counterscroll" do
  version "0.2.0"
  sha256 "ca0a6dc1f15da82a0c6e07eab94839d7e8eec01c6d60f2d688438e0438acaa6f"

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
    Counterscroll has no Apple certificate, so macOS stops it the first time. In that
    dialog click "Done", not "Move to Trash". Then open
      System Settings > Privacy & Security
    and click "Open Anyway". The app then says which permission it needs.

    After each update, remove it from the Accessibility list with "-" (System & App
    Protection Override on macOS 27.3 or later) and allow it again.
  EOS
end
