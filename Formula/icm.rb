class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.7"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.7/icm-x86_64-apple-darwin.tar.gz"
      sha256 "7d47473b566c9ffe495047a3004270b6e7b734efafcfbd32beb85d5d92797a74"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.7/icm-aarch64-apple-darwin.tar.gz"
      sha256 "fadaae0a5bb43bdd289b0efb181c164ff2c941520ecf907abf06d7215e1896fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.7/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1584bc4f736979d2574b4082c0894b4744bf3326d5f7ae1f1f604a21b93750d2"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.7/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31bfc3ec8208b3ecc43032809ee745ec80cf55f9d2dcab9168dd140a8b8d50f6"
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
