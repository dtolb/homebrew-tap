cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "1.1.0"
  sha256 arm: "20af4b4bf52284bf0aae2eb94d717ee73016297f982a005507a842e75972824e", intel: "7e749c8db33dfc8c2228aee41738cb72f030004928ef6a3aca6a5f86c8db317d"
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
