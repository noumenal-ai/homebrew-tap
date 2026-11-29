class Pearl0 < Formula
  desc "Pre-flight causal gate for distributed systems: predict what breaks before you ship"
  homepage "https://noumenal.world/pearl0"
  version "0.5.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/noumenalai-pearl0-downloads/pearl0/0.5.4/pearl0-darwin-arm64"
      sha256 "1adfea156b8b3175fb9e1872fbefc571b2c3e76f6fd7c0cd8c6f58c50592730d"
    end
    on_intel do
      url "https://storage.googleapis.com/noumenalai-pearl0-downloads/pearl0/0.5.4/pearl0-darwin-amd64"
      sha256 "611e743d2973a05566be4dbab965d8fcdd10a135b33a0a59a91aba3f672acb67"
    end
  end
  on_linux do
    on_arm do
      url "https://storage.googleapis.com/noumenalai-pearl0-downloads/pearl0/0.5.4/pearl0-linux-arm64"
      sha256 "f95235bd20abb68d4d329d89c6135286604b5b46086f85eeaafb8aceb6222b3b"
    end
    on_intel do
      url "https://storage.googleapis.com/noumenalai-pearl0-downloads/pearl0/0.5.4/pearl0-linux-amd64"
      sha256 "dcbfca04738f459125f31b795d14dc64ae0aa8a21d70bb93012066ad84948855"
    end
  end

  def install
    bin.install Dir["pearl0-*"].first => "pearl0"
  end

  test do
    assert_match "pearl0", shell_output("#{bin}/pearl0 version")
    assert_match "network", shell_output("#{bin}/pearl0 selfcheck")
  end
end
