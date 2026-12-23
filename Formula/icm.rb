class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.11"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.11/icm-x86_64-apple-darwin.tar.gz"
      sha256 "cd6873519618a449482eb49ed3ef1ab9e95dfc720750aa6d08f06ca9f39f1da2"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.11/icm-aarch64-apple-darwin.tar.gz"
      sha256 "160e4cdeb13fc03a002d88b32edb7615fca9bcedb279ab90a7083770ca147199"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.11/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4fd538a07e623a6af260b52db2f830ca8dd14c5aa1fdf0097f9d20ae8b956eb0"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.11/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8294e533b94e46c2f859a97536f165c0eb65664ddb0e2ca33ef8219d97cfb6c"
    end
  end

  def install
    bin.install "icm"
  end

  def caveats
    if OS.linux?
      <<~EOS
        Keyword search works out of the box. For semantic search,
        fetch the ONNX Runtime once:
          icm embeddings download
      EOS
    elsif Hardware::CPU.intel?
      <<~EOS
        Keyword search works out of the box. No ONNX Runtime 1.24+ is
        published for Intel Macs: for semantic search, set
        ORT_DYLIB_PATH to your own libonnxruntime.dylib.
      EOS
    end
  end

  test do
    assert_match "icm #{version}", shell_output("#{bin}/icm --version")
  end
end
