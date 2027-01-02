cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.9.0"
  sha256 arm: "1020094552315f25d6a06f824a1d72b2a3d4edc7dc66b9fff5df7b9ffbeed783", intel: "c4075d8ed41633177ba7d66cfb8fc2ceb750330bfd4157ad97cc855f71ec9e78"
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
