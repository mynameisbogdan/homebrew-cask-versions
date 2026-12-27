class MiseBin < Formula
  desc "Polyglot runtime manager (asdf rust clone)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.15"
  license "MIT"
  url "https://github.com/jdx/mise/archive/refs/tags/v2026.12.20.tar.gz"
  sha256 "d27e7108c47bc1070b2b67787b6d0bd131619948d1a1abb632e2a66cd668383e"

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
