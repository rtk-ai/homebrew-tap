class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.9"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.9/icm-x86_64-apple-darwin.tar.gz"
      sha256 "e092d6efcc7ee490a3a8a150c21a590ce15a097fac9505a278deec78e4686eae"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.9/icm-aarch64-apple-darwin.tar.gz"
      sha256 "943a25042300ef530d11f2a8516ee776429b8cda20676351dba4099030784cf4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.9/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad4e25f0588d9088f46b2b30f35511eba44e7ec020c7fb9cdfd0ec5d323ae261"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.9/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "633fb771748454750edb047f2122eb93862f2685ad7afabef6a8439df9f390b3"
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
