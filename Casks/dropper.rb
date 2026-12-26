cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.31.0"
  sha256 arm: "f7c627cc834e62cf231896398919c91800e7a509d0c335a33dcee317c022f140", intel: "15b98f72b584b60bd4bd8dda9040f4d0f43d17f1a3c5ebd7464179c9d6c18da2"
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
