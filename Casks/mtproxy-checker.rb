cask "mtproxy-checker" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.2"
  sha256 arm:   "ca5ba0fe815ea961dadbeb2df0ad4fa3c82769f0c21d8fb9712d996eab8b3344",
         intel: "6c66a9e17d86ce9be57e67ae1810f8101873a37da8a80d437e5b7cc0af0728e0"

  url "https://github.com/KamishiroIyamoto/mtproxy-checker/releases/download/v2.0.2/mtproxy-checker_#{version}_darwin_#{arch}.tar.gz"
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
