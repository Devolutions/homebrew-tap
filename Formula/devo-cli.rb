class DevoCli < Formula
  desc "Devolutions CLI for RDM, Devolutions Cloud and Devolutions Server workspaces"
  homepage "https://devolutions.net"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://cdn.devolutions.net/download/devo-cli-osx-arm64-2026.3.4.0.tar.gz"
      sha256 "8d20145cd214e910c996f27476530ed77b7751f65f05a8f50ef76d41f8e2a80a"
    end
    on_intel do
      url "https://cdn.devolutions.net/download/devo-cli-osx-x64-2026.3.4.0.tar.gz"
      sha256 "39713e8fac305c79d6ce32796a2c82fd3bf132ed4f76fc750d3accf8b5b801d7"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.devolutions.net/download/devo-cli-linux-arm64-2026.3.4.0.tar.gz"
      sha256 "e80a2d85f4fe88facac0e738a06cc19da410c60c3caaa56cd4181bce75395b36"
    end
    on_intel do
      url "https://cdn.devolutions.net/download/devo-cli-linux-x64-2026.3.4.0.tar.gz"
      sha256 "67866a8d6c93d18a2f67a0e97f3065b4a807126bae9b99f5c36e89e524c4dabb"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"devo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devo --version")
    refute_empty shell_output("#{bin}/devo generate passphrase").strip
  end
end
