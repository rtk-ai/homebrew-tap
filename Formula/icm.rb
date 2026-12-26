class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.13"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.13/icm-x86_64-apple-darwin.tar.gz"
      sha256 "17938de77ce7dfd10e96bd67c198b0df6c143868554d016698c8d7370b33f40c"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.13/icm-aarch64-apple-darwin.tar.gz"
      sha256 "056c3e7ed2c185fd09b2e0b070bc3846d59c333faacf7f9dc927bc69c5e25ed3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.13/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ffafa9aaec568ebc22f5b8bd64d90accd1fcdd4ba05bbc0455c3376b7698f2b"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.13/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcadb3705ddfc9537fcaa799dd7077f9d7c58ba5e2f7d6fe6dc387beed14250b"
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
