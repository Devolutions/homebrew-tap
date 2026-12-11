class DevoCli < Formula
  desc "Devolutions CLI for RDM, Devolutions Cloud and Devolutions Server workspaces"
  homepage "https://devolutions.net"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://cdn.devolutions.net/download/devo-cli-osx-arm64-2027.1.0.0.tar.gz"
      sha256 "c4c263d90bb665bab18a2e2bca29fbf09d295e878ad6a1c5474de7175ae1ae63"
    end
    on_intel do
      url "https://cdn.devolutions.net/download/devo-cli-osx-x64-2027.1.0.0.tar.gz"
      sha256 "fdbb9cbaf58fd7b173026eb071aafbcd96d9ea5d26d8eaedb9aadaae136310b6"
    end
  end

  on_linux do
    on_arm do
      url "https://cdn.devolutions.net/download/devo-cli-linux-arm64-2027.1.0.0.tar.gz"
      sha256 "4a2ffa4d66ede953828e550f9213e7fc13529e7df968508f28dbf623563c4d5a"
    end
    on_intel do
      url "https://cdn.devolutions.net/download/devo-cli-linux-x64-2027.1.0.0.tar.gz"
      sha256 "b12f3a1e414da65ac1b92d41608f30c67316d8882d0e869bed052a157b5cfdfe"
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
