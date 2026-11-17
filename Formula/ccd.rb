class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.4"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.4/ccd-darwin-amd64"
      sha256 "f4454ead3e92d62805082dc657b7525553a7ed89e64c68d1251f77d3ea33e04f"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.4/ccd-darwin-arm64"
      sha256 "d3c52058d6b64655f63ae6e27ea197852d4368bdf5caad5caca3264ecdc5a73f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.4/ccd-linux-amd64"
      sha256 "6d71688e5102d6eeb26d7d1260836c752efaf8f1a47ae2b6db4b65c81de2b42c"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.4/ccd-linux-arm64"
      sha256 "fc2dc9ebc7655f9170a2ffadda0be048f4435f77acb73cfa915e97c75c777aed"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.4/ccd-man.tar.gz"
    sha256 "a881b4a2123d0b4923d27639ad33c5b8df5ee5ad61e885c53be80a0bab76ce05"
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
