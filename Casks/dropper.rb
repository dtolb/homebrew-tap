cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.11.0"
  sha256 arm: "b9e1abae4016315d7358cf31c0f9f31835ee4f0c36eec69355a180bf8fb52816", intel: "cf8b72a8f647a7cfd9a5d1c8134e9b4c49781546329ea0718b819f37c3b9755d"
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
