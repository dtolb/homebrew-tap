cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.4.0"
  sha256 arm: "3998c002f9c8636739e214889992ef9ed2af53abe38e752873a993ab2b75f3fe", intel: "cf99a1ced9e14e757df3df3d65566904f27e5a6470eaaab5da59253ee6bf3b76"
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
