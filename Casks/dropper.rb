cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "1.0.0"
  sha256 arm: "239f06edda988adced95df38821d1f90b08c01a113cbdaa4c8680ec9dac7eaed", intel: "26a5d33b8320b497776be6e0faeff7e13e32900bcb9923cf7645e06ab4f63190"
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
