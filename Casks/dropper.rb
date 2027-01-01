cask "dropper" do
  arch arm: "arm64", intel: "x64"
  version "2.3.0"
  sha256 arm: "be5e71da33277484f80b1cb00ae6a3c2be8357cd2df2710e737b5662125d2184", intel: "b2c55612b7cbd13903615ff47d2c66ea966af8da2098be75bab05e0d0712fbc6"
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
