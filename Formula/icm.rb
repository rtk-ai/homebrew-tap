class Icm < Formula
  desc "Permanent memory for AI agents — MCP server with hybrid search"
  homepage "https://github.com/rtk-ai/icm"
  version "0.11.12"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.12/icm-x86_64-apple-darwin.tar.gz"
      sha256 "c6ad8f65f032a426d37e3772f073c8405670c0cc964a4c938f045728be41a516"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.12/icm-aarch64-apple-darwin.tar.gz"
      sha256 "0faba58fee13d05be902daaf3012b0e266ade9a8e5677f4ac4168405b4c9db95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.12/icm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00ea5c7752665553f78feea8b0ab8e55326951289dfe6444c5a380a73d443113"
    end
    on_arm do
      url "https://github.com/rtk-ai/icm/releases/download/icm-v0.11.12/icm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c92afb6f1629aba78603031f0b60fd5c1969ebb2c950c1da452a5e8617960e78"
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
