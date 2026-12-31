cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.1.0"
  sha256 arm: "f202c5a62ec12cc54c1e513106a3c61edae8ba15a1e0cb68b17aa66d9c867882", intel: "b619dc4df22cbd3976802152bd77ebe69a099a768c47f4b86e95b0547111abc1"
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
