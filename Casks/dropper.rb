cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.0.0"
  sha256 arm: "87ed80ad1067b27cc9184ffa997406cc5e9ae64626b14f155afa5e6442fcc7a2", intel: "a7fb9765abb2ab8f38c0eae7f6ac0b5b58adf2daa1030e31b3e0da4265a7b40c"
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
