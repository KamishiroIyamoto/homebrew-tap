cask "mtproxy-checker-gui" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.6"
  sha256 arm:   "238991809f6c0436b14a6e3e6aa94c2f9583bcade3c05f3c28726440631cae13",
         intel: "573b872e7299c6d341f2a1b88521aae53f0ead00523fff2131ea9a6f5ac71ebc"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker-gui/releases/download/v1.0.6/mtproxy-checker-gui_#{version}_darwin_#{arch}.dmg"
  name "MTProxy Checker GUI"
  desc "GUI for checking MTProto proxies"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker-gui"

  app "MTProxy Checker.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MTProxy Checker.app"]
  end
end
