class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.10"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.10/icm-x86_64-apple-darwin.tar.gz"
      sha256 "20e61bb8a3b014446cace3c4c15f98591fc845e4cb960f4459974ae9f6532e43"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.10/icm-aarch64-apple-darwin.tar.gz"
      sha256 "08e9f6fce771ce92db00847b3f865adcdae902c56fa474eab680baee0352b4c1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.10/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "566602f0957d51d78d85e5b4119fbc3bcf437287e9430c86b39dd613ebc0d170"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.10/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17a1f6f2294452a9677108fc0a032c2d2000ffe58db2a30c65b1ced4f90092dc"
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
