cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.29.1"
  sha256 arm: "6f32ef96dc9b292228c0da33f8c534a911bb0208c772741180ea4a1c326eb89f", intel: "6ac24662fa52942e46b0c7d24eba92b20302b555b592d5dae2efa3076f544266"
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
