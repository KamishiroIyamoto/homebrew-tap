cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.1"
  sha256 arm:   "dacb226abc10ec6db3418d5168304b6585acff25370f63490523a1fa8bc450b1",
         intel: "e9754bb9a8c90101ba53f7d60410b410ff61b8624290105ac8a3c48a28069825"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.0.1/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
  name "mtproxy-checker"
  desc "A small Go utility that checks which MTProto proxies work"
  homepage "https://github.com/KamishiroIyamoto/mtproxy-checker"

  binary "mtproxy-checker"

  # The binary is not signed or notarized: remove the quarantine flag
  # so that Gatekeeper doesn't block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/mtproxy-checker"]
  end
end
