class RtkOss < Formula
  desc "Rust Token Killer - Apache-2.0 edition: hook rewrite and command filters"
  homepage "https://www.rtk-ai.app"
  version "1.3.0"
  license "Apache-2.0"

  conflicts_with "rtk", because: "both install the rtk binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-oss-aarch64-apple-darwin.tar.gz"
    sha256 "a6c8188d84e0f412418748febb2fe9ae819bf79974d7822384b072a7f9de10fc"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-oss-x86_64-apple-darwin.tar.gz"
    sha256 "ba587b28643cdb883985b9546a8c919ca115f443c18d423549276f3211ae9fcb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-oss-aarch64-unknown-linux-musl.tar.gz"
    sha256 "432098dc93120f5645c6e69c7b2b5bbd50f754fd0139fcac4faa35dcdd71b68e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-oss-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e24a74d05cc66fe7e4eaa31421198314bbb68ad434570141808c58ee2bf4035a"
  end

  def install
    bin.install "rtk"
  end

  test do
    system "#{bin}/rtk", "--version"
  end
end
