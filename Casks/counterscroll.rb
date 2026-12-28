cask "counterscroll" do
  version "0.2.1"
  sha256 "75645c85610794d9c34b7b4c64deb0ab6ede3119cb08ae8b43e377e6a0393947"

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
