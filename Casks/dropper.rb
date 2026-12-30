cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "1.0.1"
  sha256 arm: "7afd3223bdaf97b6ff61a3003cb8676c2b5066ecafef980e3142c050477d5075", intel: "7fc95846cbb80d14cd2716a97dee4e9ff775e16e7aada356570f10259b84244b"
  url "https://dropp.sh/cli/v#{version}/dropper-darwin-#{arch}.tar.gz"
  name "Dropper CLI"
  desc "Drop a static page, get a URL — CLI for dropp.sh"
  homepage "https://dropp.sh"
  livecheck do
    url "https://dropp.sh/cli/manifest.json"
    strategy :json do |json| json["version"] end
  end
  binary "dropper"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/dropper"]
  end
end
