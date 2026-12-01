cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.5"
  sha256 arm:   "aad9679ad878bcc727f6b75924f64a5ea4da0a453f5385931a7e6b8d1a6cc7f6",
         intel: "499c1753e0fe7e9d0b14f9c07336998f29bef305ded6fd234970a9b119766036"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.0.5/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
