class Rtk < Formula
  desc "Rust Token Killer - High-performance CLI proxy to minimize LLM token consumption"
  homepage "https://www.rtk-ai.app"
  version "1.4.0"
  license all_of: ["Apache-2.0", "BUSL-1.1"]

  conflicts_with "rtk-oss", because: "both install the rtk binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.4.0/rtk-aarch64-apple-darwin.tar.gz"
    sha256 "fc29c0490326f1a165283f5cab5a33f41849f13f1b1aec9f163dcab4715c7044"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.4.0/rtk-x86_64-apple-darwin.tar.gz"
    sha256 "f80213989170874ca32b41a719eeebd8060ed4ce625db27204714f1efdaccb62"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.4.0/rtk-aarch64-unknown-linux-musl.tar.gz"
    sha256 "ecea6d948997175637c118f5a083353276cd7f5e9e83b14bf687083121473167"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.4.0/rtk-x86_64-unknown-linux-musl.tar.gz"
    sha256 "de84bd34266d0bcf78b7a33c94e603611ad29df3eacf8cc24cec411466d141c9"
  end

  def install
    bin.install "rtk"
  end

  def caveats
    <<~EOS
      rtk is installed! Get started:

        # Initialize for Claude Code
        rtk init -g          # Global hook-first setup (recommended)
        rtk init             # Add to ./CLAUDE.md (this project only)

        # See all commands
        rtk --help

        # Measure your token savings
        rtk gain

      Full documentation: https://www.rtk-ai.app
    EOS
  end

  test do
    system "#{bin}/rtk", "--version"
  end
end
