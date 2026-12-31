cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "1.1.1"
  sha256 arm: "67335b23be4f7240042fbb763618a75001d6c36914dc8067c462cb1cf76ceba5", intel: "c5b842658341cba0d625c85f430d0d15ebc9b4501135c65594a779d33f7715d2"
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
