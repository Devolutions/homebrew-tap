cask "devolutions-powershell" do
  arch arm: "arm64", intel: "x64"

  version "7.7.0.2"
  sha256 arm:   "8f38eccd96fec37fbd82cbf5e2cec3a44ba1b189e5ccc547d359aa9156ff709b",
         intel: "64168f9b4bb417856053c170bcc28b91982a9f977660245d52b60a0a3d9505b1"

  url "https://github.com/Devolutions/pwsh-distro/releases/download/v#{version}/Devolutions.PowerShell-#{version}-osx-#{arch}.pkg"
  name "Devolutions PowerShell"
  desc "PowerShell distribution built by Devolutions"
  homepage "https://github.com/Devolutions/pwsh-distro"

  depends_on :macos

  pkg "Devolutions.PowerShell-#{version}-osx-#{arch}.pkg"

  uninstall pkgutil: "com.devolutions.powershell"
end
