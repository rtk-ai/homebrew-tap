class Rtk < Formula
  desc "Rust Token Killer - High-performance CLI proxy to minimize LLM token consumption"
  homepage "https://www.rtk-ai.app"
  version "1.3.0"
  license all_of: ["Apache-2.0", "BUSL-1.1"]

  conflicts_with "rtk-oss", because: "both install the rtk binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-aarch64-apple-darwin.tar.gz"
    sha256 "f815ede4d19294150fb4d5cd6be337a2007ac621b8d3f669f5c9dce7996ef134"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-x86_64-apple-darwin.tar.gz"
    sha256 "c60a043078b119053d9ddad781778007f1483e78e567900a3218dc5a48b6ee2f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-aarch64-unknown-linux-musl.tar.gz"
    sha256 "82c3f2e3e60dc11f7e2c55656ca262fd52108ebe521f5cd3cae90c6a17691dc9"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-x86_64-unknown-linux-musl.tar.gz"
    sha256 "cdef84131115926a1a9c42aa4ec24cdadfac430d757f90424d3c07876aa83163"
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
