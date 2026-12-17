cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.28.0"
  sha256 arm: "79f3d576b48bdaf5f75d259b6b5076810d18dc4c4925eca7e6f82b0a1082d516", intel: "2c4e33e636584cb4863ad31669473c6832ed1f1619f7d175ecf4366f87d07ee9"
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
