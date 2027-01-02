cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.10.0"
  sha256 arm: "df4ba69345d73dc965252bbdbd11dfbbd163cf95aaeb64a620fc3a7c68017627", intel: "3831b058f35614c02f482a1ec3d4cca4a9c39d83a0794edc973ce9d5a0a17b8b"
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
