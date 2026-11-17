class Pearl0 < Formula
  desc "Pre-flight causal gate for distributed systems: predict what breaks before you ship"
  homepage "https://noumenal.world/pearl0"
  version "0.5.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.1/pearl0-darwin-arm64"
      sha256 "84106e7b6c08cb5207451af531ef18388ce12b526824c6869247d0870b296740"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.1/pearl0-darwin-amd64"
      sha256 "334fd32d1f4695c9df4cfac214822295e5a9a1a1bad683a8fc47bf99b9971216"
    end
  end
  on_linux do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.1/pearl0-linux-arm64"
      sha256 "fc68719f051100c29f9f478400053fe573c0395c0701b59fa4f54ef492b8650f"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.1/pearl0-linux-amd64"
      sha256 "15368522cde86790e013b875a740e217c348db4ceac360f95c5b65871ae5e142"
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
