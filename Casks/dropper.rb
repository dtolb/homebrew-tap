cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "1.0.2"
  sha256 arm: "94917c3a01b7897b97fdbfec4c274d3247cf75b74291e02219374d7b9aa2e611", intel: "ad9ce89cf8278abc2c010e219569c4340175a3dd04879fc048bd4ffd5cfa2540"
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
