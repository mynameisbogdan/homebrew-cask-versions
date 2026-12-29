class MiseBin < Formula
  desc "Polyglot runtime manager (asdf rust clone)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.21"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jdx/mise/releases/download/v#{version}/mise-v#{version}-macos-x64.tar.xz"
      sha256 "23e443981a6c941cb702ac2c0e7c53388f44a17c6c208cc55d13e4a75676b4e8"
    end

    on_arm do
      url "https://github.com/jdx/mise/releases/download/v#{version}/mise-v#{version}-macos-arm64.tar.xz"
      sha256 "cf6b0cb93bf6f909da32982da14389324fbec7d05184c9e4385be2bdbf137aca"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  uses_from_macos "bzip2"

  conflicts_with "mise", because: "both install a 'mise' executable"
  
  # downloads crates during install and binaries in the test
  deny_network_access! :postinstall

  def install
    libexec.install Dir["*"]

    bin.install_symlink libexec/"bin/mise"
    man1.install Dir[libexec/"man/man1/mise.1"]
    lib.mkpath
    touch lib/".disable-self-update"
  end

  def caveats
    <<~EOS
      This formula installs a prebuilt macOS binary of mise.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mise version")
  end
end
