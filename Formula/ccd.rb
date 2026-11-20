class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.5"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.5/ccd-darwin-amd64"
      sha256 "e42e24b2019f4e47f7693a9db91c60d409531af2fa6bdb86dff515b0f81daa15"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.5/ccd-darwin-arm64"
      sha256 "8c18fee16542c150f46969837a3271915bd4144f9b6e32a05ab4e98edae4933a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.5/ccd-linux-amd64"
      sha256 "5ef7396e1a3d0320aba3f5c9e4ceaa5cb25fea595babf75b849f4f2712fd0bdc"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.5/ccd-linux-arm64"
      sha256 "81a8c0f412cd7858f298e2bc3da5a1e88cc147cf9e9e1d15fca1f803d11fa631"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.5/ccd-man.tar.gz"
    sha256 "75f7972b862d170ccf28c0c4a60c00666b8aeca2deea9f50e5d64fb06abfbde3"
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
