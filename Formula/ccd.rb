class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.9"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.9/ccd-darwin-amd64"
      sha256 "0482d57ee7b3e8889ac4dcb6597e21bb12d32dff359e9b07811a21b6c607a153"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.9/ccd-darwin-arm64"
      sha256 "384bb6d102599ca9c1c1d87594f58494e0fc51d6c67ecae9808ade5653b3175c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.9/ccd-linux-amd64"
      sha256 "80f652934237b0302255cc94412ef992305c00876196a1d1392171355bbe6b1b"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.9/ccd-linux-arm64"
      sha256 "f30914001ee8577d907b49b5c6a3f274e432e6d1491c317f2924905a31220939"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.9/ccd-man.tar.gz"
    sha256 "64de7d11f2ddff886d764bbae7d2b271c3926f4ec687fbc0c6b013bd3646ff0a"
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
