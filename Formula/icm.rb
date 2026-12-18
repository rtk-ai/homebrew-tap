class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.8"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.8/icm-x86_64-apple-darwin.tar.gz"
      sha256 "7e538271b1fc8a347cae57d82ced562cacd967c2aa6de46af02a64d9e7a89689"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.8/icm-aarch64-apple-darwin.tar.gz"
      sha256 "e865c42bbdeb0259e7fbaf06cf487ae1aecb60c24fec2048df4af90cab62b9f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.8/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b67fb412efaeab75b78d475824175d2b4d3e1bcb09e381869b6634405edb5646"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.8/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a029d3cfb8fca38244b676abd8bf148ba737d3caaf1bbba3b8e0b23752050ea6"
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
