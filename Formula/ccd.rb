class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.7"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.7/ccd-darwin-amd64"
      sha256 "c3117c93916fd34a7dcfb95df26ccad352cee363ba66df0d847bcc3427b347d8"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.7/ccd-darwin-arm64"
      sha256 "8cf54cddb732dd126096fd126713d0920b1cc0284c68d42b592ca10e2236c278"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.7/ccd-linux-amd64"
      sha256 "d0e9759f6fc3270255d171aa11942ec9f0dd345d504b6ee479b40c7f9e208dee"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.7/ccd-linux-arm64"
      sha256 "93f40dd0e1232dd1ec4c2bcc260e01f1e89ca1d9d790aa17fb137dcd1bfe7e48"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.7/ccd-man.tar.gz"
    sha256 "b97087d6eefb175f5a871af8c424918d7bd77ac1bc38bdb3537dff0d4da077a6"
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
