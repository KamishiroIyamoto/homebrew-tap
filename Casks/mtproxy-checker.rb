cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.1.2"
  sha256 arm:   "865da6eac0a0933bee66fdfd2790387eb141b2ab17d06110dba8cf5ecafd6e7e",
         intel: "e161d48ed6915187fef35d7352381fec21b680d1fb431ffbb85ddcde65ed5264"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.1.2/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
