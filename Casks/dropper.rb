cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.33.0"
  sha256 arm: "d6cbb2337d596fa19183123d81224995d1428ba643e8a6f4a26bbef3ab3aa4e4", intel: "03c1473f19f973f1e84d88e48ee07abce4507817925bbf22149763fafa8e14b7"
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
