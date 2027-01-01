cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.2.0"
  sha256 arm: "f6b4d9bbceece8240bb8fab3739576502eb232bb99ea35d71eb780b1f7868a19", intel: "e911e44edf38b2f73c866e0fce9b1358ce356ba918adea43512c4867272961c0"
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
