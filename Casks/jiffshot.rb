cask "jiffshot" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "dddbf057ae759b2d96b5d382fdbbad46873e1fb47a4fec703e71385bfbacc171",
         intel: "936432b35bdbbd30c929907cd3bb6915db56b27b351a45e2fef2c3716266b7a1"

  url "https://github.com/Devolutions/jiffshot/releases/download/v#{version}/Devolutions.Jiffshot-macos-#{arch}-#{version}.dmg"
  name "Jiffshot"
  desc "Screenshot, screen recording and annotation tool"
  homepage "https://github.com/Devolutions/jiffshot"

  depends_on macos: :ventura

  app "Jiffshot.app"
end
