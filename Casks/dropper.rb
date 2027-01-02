cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.8.0"
  sha256 arm: "7bbbd350d3468c7ccc9e855d29bd2f77e7891e0bc4dbe2c6795c8cb93ce728a7", intel: "bbc163f8f0e19b1687383e77e0ee6e090b42162a730822c32e08c8dd1c5b28f1"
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
