cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.29.0"
  sha256 arm: "8db16c2d074888816f54af7e00774b0878a880d34faacd1b2aea0b1cc5d4efbd", intel: "765eaf5e36148da1dfaca125cc77c87fd5f2f354818c0a6f85213312429b2201"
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
