class MiseBin < Formula
  desc "Polyglot runtime manager (asdf rust clone)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.15"
  license "MIT"
  url "https://github.com/jdx/mise/releases/download/v2026.12.15/mise-v2026.12.15-macos-x64.tar.xz"
  sha256 "3a98d53601dab9159bf239267ee3d1272b93c33d3df3a093cb06d28a08b48e9c"

  livecheck do
    url :stable
    strategy :github_latest
  end

  uses_from_macos "bzip2"

  conflicts_with "mise", because: "both install a 'mise' executable"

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
