class Pearl0 < Formula
  desc "Pre-flight causal gate for distributed systems: predict what breaks before you ship"
  homepage "https://noumenal.world/pearl0"
  version "0.5.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.2/pearl0-darwin-arm64"
      sha256 "fa9079161226c775b7c9736ada15ce59d112dabbe310150169a0b50194e7d89b"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.2/pearl0-darwin-amd64"
      sha256 "8bb95dd49c4aa308dfac561ccf1417a7d807786aa63d695fa59410d2d6eba290"
    end
  end
  on_linux do
    on_arm do
      url "https://downloads.noumenal.world/pearl0/0.5.2/pearl0-linux-arm64"
      sha256 "4bdaccb1294ef56c4010779c75228a9ae4814061565ed4470fd293f4a9dd0c8b"
    end
    on_intel do
      url "https://downloads.noumenal.world/pearl0/0.5.2/pearl0-linux-amd64"
      sha256 "1cb78e9217c3773f532f38aaa0c128d93969f7195b7423112bec89382e42d958"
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
