class NemoSpeech < Formula
  desc "Native CLI for NVIDIA speech recognition, synthesis, and translation"
  homepage "https://github.com/NVIDIA/NeMo-Speech.cpp"
  license "Apache-2.0"

  uses_from_macos "curl"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/NVIDIA/NeMo-Speech.cpp/releases/download/v0.3.0/nemo-speech-0.3.0-macos-aarch64-metal.tar.gz"
      sha256 "2b972ed8b5dba07492212acf8cb75cbf34ecb141198ffa1997febe84b7c4d9ed"
    end
    on_intel do
      url "https://github.com/NVIDIA/NeMo-Speech.cpp/releases/download/v0.3.0/nemo-speech-0.3.0-macos-x86_64-cpu.tar.gz"
      sha256 "97e98aa5eb82dffa4f513f26336b5301d792c9fb43f720ac8f9520a0e92ffe3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NVIDIA/NeMo-Speech.cpp/releases/download/v0.3.0/nemo-speech-0.3.0-linux-aarch64-cpu.tar.gz"
      sha256 "56858eaf50d19b05902c043f65d0057352bdc107ae380c41053bfbddfc204bf1"
    end
    on_intel do
      url "https://github.com/NVIDIA/NeMo-Speech.cpp/releases/download/v0.3.0/nemo-speech-0.3.0-linux-x86_64-cpu.tar.gz"
      sha256 "255f12b722ab15b2a38a51cf125d56e3fa97058b528f7e895b39d6a473deb06e"
    end
  end

  def install
    odie "The upstream binaries require macOS 13.3 or later." if OS.mac? && MacOS.version < "13.3"

    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/nemo-speech"
  end

  test do
    catalog = JSON.parse(shell_output("#{bin}/nemo-speech model list --json"))
    assert_includes catalog.fetch("models").flat_map { |model| model.fetch("aliases") }, "nemotron-en"

    output = shell_output("#{bin}/nemo-speech model info #{testpath}/missing.gguf --json 2>&1", 3)
    assert_equal "missing_model", JSON.parse(output).dig("error", "type")
  end
end
