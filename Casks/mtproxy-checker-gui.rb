cask "mtproxy-checker-gui" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.5"
  sha256 arm:   "85225c6069bda56efb244d7c2a563d030c5b09082a194a33a5429e1c2b7b37ad",
         intel: "83317cf38bfcc99990c5b640094671e1641e3adf5e300a05598cf35270f9171e"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker-gui/releases/download/v1.0.5/mtproxy-checker-gui_#{version}_darwin_#{arch}.dmg"
  name "MTProxy Checker GUI"
  desc "GUI for checking MTProto proxies"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker-gui"

  app "MTProxy Checker.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MTProxy Checker.app"]
  end
end
