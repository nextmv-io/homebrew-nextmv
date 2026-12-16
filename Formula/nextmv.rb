class Nextmv < Formula
  desc "The Nextmv CLI allows you to manage and deploy decision models and interact with them."
  homepage "https://www.nextmv.io"
  version "1.16.0"
  license "Apache-2.0"

  # Only Apple silicon is supported on macOS; there is no Intel macOS binary.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-macos-arm64.zip"
    sha256 "260fe77422618fbc1a27f4d65cd94b57a6128eead197c5eff1420ec8045bdcab"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-linux-arm64.zip"
      sha256 "e708094a62720fbb4bdf5ab514d617ba80b9da07d813dd026a7d2f8941fcb4cb"
    else
      url "https://github.com/nextmv-io/nextmv-py/releases/download/nextmv-v#{version}/nextmv-linux-x64.zip"
      sha256 "74650b33d92cd327fc095fb04acd33a3b271440bb6e1240f08523ad294649f13"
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
