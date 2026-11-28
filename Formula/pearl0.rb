class Pearl0 < Formula
  desc "Pre-flight causal gate for distributed systems: predict what breaks before you ship"
  homepage "https://noumenal.world/pearl0"
  version "0.5.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.3/pearl0-darwin-arm64"
      sha256 "7f7f86117eefdee12c29d3ea1f8f92fb50889070bdf9de097dd594dc81e30e4e"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.3/pearl0-darwin-amd64"
      sha256 "04742721ea742ad96bfe530e3bc5b1d21eeeb629765a9c91ba267c4e3c2397e5"
    end
  end
  on_linux do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.3/pearl0-linux-arm64"
      sha256 "d52b966546c71fc052e15c99bf10cc86aa9579c553544d9af2f6cf75c1c1a061"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.3/pearl0-linux-amd64"
      sha256 "f607c53499a89088125bab177492a70773b9cae5efc78483d2291cdb7ff78b7e"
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
