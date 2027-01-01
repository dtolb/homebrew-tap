cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.6.0"
  sha256 arm: "ad53580c2db3da91f0917ec464138347b93b4c0bbb50122a5bbbf9eb30afacd7", intel: "264f9e89d6c9b9ecaad8f6fa629bc247f84d9e07d27414a24d3390a7d28d7641"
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
