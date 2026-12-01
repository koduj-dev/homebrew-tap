class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.6"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.6/ccd-darwin-amd64"
      sha256 "ee2469a9f41f84d4058e194bcee963b3ae6c069a82acd31c78b28bcf0b15eaf4"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.6/ccd-darwin-arm64"
      sha256 "5b5baf937f4de6c78156dd9b09d5b219426c1dc67660016ba1dfbc47b7215574"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.6/ccd-linux-amd64"
      sha256 "87e6aa82d1e577298bbe49550cf9faf59adf0caf86ae891e9d55d439324f1076"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.6/ccd-linux-arm64"
      sha256 "d462a4a8b390e11fd2d044b862e5cfe2ddc337517505659e94c911239fdb8553"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.6/ccd-man.tar.gz"
    sha256 "4301429b67288a8f4cf296bea440678f5477e8d35e9cf0bfd7487103885cefed"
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
