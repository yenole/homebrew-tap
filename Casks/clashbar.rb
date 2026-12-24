cask "clashbar" do
  version "0.3.7"

  on_arm do
    sha256 "630b5fe27d46198150f4efd6a0f2e64ed532429bbddaa951a058c16f4393c36c"

    url "https://github.com/Sitoi/ClashBar/releases/download/v#{version}/ClashBar-#{version}-apple-silicon.dmg"
  end
  on_intel do
    sha256 "18d03d3ec2a7082b27fa2f4ea59d4f0a0f71d01705fd5761a849d668118e48ba"

    url "https://github.com/Sitoi/ClashBar/releases/download/v#{version}/ClashBar-#{version}-intel.dmg"
  end

  name "ClashBar"
  desc "Clash client"
  homepage "https://github.com/Sitoi/ClashBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ClashBar.app"

  zap trash: [
    "~/Library/Application Support/ClashBar",
    "~/Library/Caches/com.sitoi.ClashBar",
    "~/Library/Preferences/com.sitoi.ClashBar.plist",
  ]
end
