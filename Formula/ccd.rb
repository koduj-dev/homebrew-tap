class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.10"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.10/ccd-darwin-amd64"
      sha256 "f606775260211e3aea6e6a2cca57bb53accf9f8838698368910827e00bc01b58"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.10/ccd-darwin-arm64"
      sha256 "f7bfc46063ae1dc0614529541d8559edc12cfc34c9b73636cee96197bab47b70"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.10/ccd-linux-amd64"
      sha256 "68e93ec4cb604f0654126481329afcede18e1464663861781d93b783dbe31ce8"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.10/ccd-linux-arm64"
      sha256 "7355a94bdd0e65350cd7b87d7e916d8dfec53f918b61a0b88cd7223fb6024fe8"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.10/ccd-man.tar.gz"
    sha256 "9a48f93436d3ee896c09c24b9492449ebca6db21f8c89fb62b6dc954adcac19e"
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
