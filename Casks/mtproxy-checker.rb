cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.6"
  sha256 arm:   "a3ede06f58eab3df4a17ff9f9c21404e05c647e879c85fcc9337f4541ab79314",
         intel: "559f2ba0224de0fb69bd1dc4385e794b3a7664e36366f79af2602f86e74c47c6"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.1.6/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
