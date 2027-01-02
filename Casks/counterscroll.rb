cask "counterscroll" do
  version "0.2.5"
  sha256 "c7b6bf2bc131d086b4d6b195ed27762e16f1ee80f17ad5a85020bcd448d2e922"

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
    Counterscroll needs a permission; its window says which one and opens System Settings.

    Updating from 0.1.1 or older: remove Counterscroll from the Accessibility list with "-"
    (System & App Protection Override on macOS 27.3 or later) and allow it again, once.
    Later updates keep the permission.
  EOS
end
