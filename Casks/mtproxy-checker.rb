cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.3"
  sha256 arm:   "6887114e535e17f684ca807fce7b8b16fad078459b92ac59fed2b94acd7ad880",
         intel: "ef222a60b719d9a7cf25f75400695f98413dc1065d8cf5b39b5e996b518e4b55"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.1.3/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
