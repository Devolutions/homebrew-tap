cask "unigetui" do
  arch arm: "arm64", intel: "x64"

  version "2027.1.0"
  sha256 arm:   "f4ad6d03267b88ec73157fd92f061ee427cf962d61091bf5862287aa52224dbb",
         intel: "dd40b5649dff808b7c92128c6db1a9835a2136420da3f95fdd97bdb0c5634cd1"

  url "https://cdn.devolutions.net/download/Devolutions.UniGetUI.macos-#{arch}.#{version}.0.dmg"
  name "UniGetUI"
  desc "Graphical interface for package managers"
  homepage "https://devolutions.net/unigetui/"

  depends_on macos: :monterey

  app "UniGetUI.app"
end
