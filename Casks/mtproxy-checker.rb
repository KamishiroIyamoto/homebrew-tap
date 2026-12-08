cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.4"
  sha256 arm:   "9509232f53739b41992c5dd1415426bb460c52dbad65f06005bdb5cbbed5dab3",
         intel: "3ee58ab727be5c48bb587fe3b69e7433622d7e9d75e24134fc2acec941c7ffe0"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.1.4/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
