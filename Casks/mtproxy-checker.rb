cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.0"
  sha256 arm:   "cc1828140c9d512030d9d6c6f39b033686fc5a7826584994dec4e9ee4c906341",
         intel: "6f730ef40344aee78de065d723ea1b97e4a5bffff449b0760e7f75e7d14f72ed"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.1.0/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
