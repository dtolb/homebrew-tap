cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.5.0"
  sha256 arm: "89861ff70d6c26c1a5c9560a018c12a5002d40ac52ee13c294c8ec4b4271cb0d", intel: "8c49526fe9c71953470773c89efecb1f6265c51aff97ccf6cab4da6aa6e6662c"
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
