cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "0.30.0"
  sha256 arm: "5560721bfa26488882d03bd5b9dd9b722eda4400409a89f7630172f70edd987b", intel: "6adacb251aafeb08b9e4aa2a8f97a00bfd929ecd010154b674cf97006add8bc8"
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
