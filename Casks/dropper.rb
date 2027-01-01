cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.7.0"
  sha256 arm: "2cd8048369880965a8ed456c3e6a5e8ac7080d1348fb5ac08c57d57d1186422e", intel: "9ac8855e0884610f02e236231a42b11fc09a1f422c4497529d20dfb9cdccb621"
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
