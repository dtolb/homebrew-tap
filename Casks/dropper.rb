cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.32.0"
  sha256 arm: "919408ab7e03ee3bb29ee3911a7dde603063855966dc42b1e4e21d24cd68da86", intel: "39cc8469736db93252eebbf9e9cf504b221c65e71439517627257e2587b48a19"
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
