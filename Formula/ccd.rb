class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.8"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.8/ccd-darwin-amd64"
      sha256 "fa0d8a1a33bcd677d7c2da165a27028cff8a31759511dc12178f5dd09208314f"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.8/ccd-darwin-arm64"
      sha256 "58b2fbdd2b9c80e35c2b0c1fbfa7fb548e04ca969c6a1290d5302843820306e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.8/ccd-linux-amd64"
      sha256 "aa0aacedbaa520edd11be64a2810e8f19bfc63c4a4bc0da87dc2126a511d4b4d"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.8/ccd-linux-arm64"
      sha256 "398e028bcb9e0f47729ecda9edf0ee2fd6c1d853224164fbadd1615dfaac18a5"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.8/ccd-man.tar.gz"
    sha256 "96b46c8bd26c8fceb504e813377d2c42dbe8aca206650dc38ec9e99afa47e542"
  end

  def install
    # The release asset is the bare binary (ccd-<os>-<arch>); only one is
    # downloaded per platform, so install it under the canonical name.
    bin.install Dir["ccd-*"].first => "ccd"
    resource("man").stage { man1.install Dir["*.1.gz"] }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccd version")
    assert_path_exists man1/"ccd-serve.1.gz"
  end
end
