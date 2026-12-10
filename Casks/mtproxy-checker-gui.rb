cask "mtproxy-checker-gui" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2"
  sha256 arm:   "34ca3d1354268a9b976027dedffbf0021ba37c53eff951c2140ab82901b48e03",
         intel: "cf590e7f29e6f8933734ac3ff109fc890f841f92a6358dadd61018664eee7481"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker-gui/releases/download/v1.0.2/mtproxy-checker-gui_#{version}_darwin_#{arch}.dmg"
  name "MTProxy Checker GUI"
  desc "GUI for checking MTProto proxies"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker-gui"

  app "MTProxy Checker.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MTProxy Checker.app"]
  end
end
