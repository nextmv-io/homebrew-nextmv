class Nextmv < Formula
  desc "The Nextmv CLI allows you to manage and deploy decision models and interact with them."
  homepage "https://www.nextmv.io"
  version "1.15.0"
  license "Apache-2.0"

  # Only Apple silicon is supported on macOS; there is no Intel macOS binary.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-macos-arm64.zip"
    sha256 "948d1680d6aa410959c6df7a83a6bfc1355587def9ba932f222e4ebcecdca56b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-linux-arm64.zip"
      sha256 "7c3becec9be89be410f18eb08deeb2a1f654363b8042b2e3394bbcfb8bfd65fd"
    else
      url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-linux-x64.zip"
      sha256 "e16dc4ae6c3f6a6f6c91b0124157c3aac759fc51655857a0d4c2b07416a751b1"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"nextmv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextmv --version")
  end
end
